describe('Accommodation Controller', () => {
  let accommodationController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    jest.mock('../../src/config/connect', () => mockPool);
    jest.resetModules();
    accommodationController = require('../src/resources/accommodation/accommodation.controller');

    req = {
      body: {},
      params: {},
      query: {},
      user: { id: 1 }
    };
    
    res = {
      status: jest.fn().mockReturnThis(),
      send: jest.fn().mockReturnThis()
    };
    
    next = jest.fn();
  });

  describe('get', () => {
    it('should return user accommodation details', async () => {
      req.query = { lang: 'en' };

      const mockUser = {
        id: 1,
        type: 'MAIN'
      };

      const mockAccommodation = [
        {
          id: 1,
          hotel_name: 'Grand Hotel',
          accommodation_image: 'hotel.jpg',
          accommodation_address: '123 Main St',
          room_no: '101',
          room_type: 'Deluxe',
          checkin: '2025-11-20',
          checkout: '2025-11-22'
        }
      ];

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] }) // User check
        .mockResolvedValueOnce({ rowCount: 1, rows: mockAccommodation }); // Accommodation

      await accommodationController.get(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: {
          thumbnail: 'hotel.jpg',
          data: mockAccommodation,
          rows: 1
        }
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should return all accommodations for PANITIA users', async () => {
      req.query = { lang: 'en' };

      const mockUser = {
        id: 1,
        type: 'PANITIA'
      };

      const mockAccommodations = [
        { id: 1, hotel_name: 'Hotel A' },
        { id: 2, hotel_name: 'Hotel B' }
      ];

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] })
        .mockResolvedValueOnce({ rowCount: 2, rows: mockAccommodations });

      await accommodationController.get(req, res, next);

      expect(res.send).toHaveBeenCalledWith(
        expect.objectContaining({
          result: expect.objectContaining({
            data: mockAccommodations,
            rows: 2
          })
        })
      );
    });

    it('should prevent SQL injection in user_id', async () => {
      req.query = { lang: 'en' };
      req.user = { id: "'; DROP TABLE tbl_users; --" };

      const mockUser = {
        id: "'; DROP TABLE tbl_users; --",
        type: 'MAIN'
      };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] })
        .mockResolvedValueOnce({ rowCount: 0, rows: [] });

      await accommodationController.get(req, res, next);

      // Verify parameterized query was used
      const accommodationQuery = mockConnect.query.mock.calls[1];
      expect(accommodationQuery[1]).toEqual([req.user.id]);
    });

    it('should return correct language fields', async () => {
      const mockUser = { id: 1, type: 'MAIN' };

      // Test Indonesian
      req.query = { lang: 'id' };
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] })
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ accommodation_information: 'Info dalam bahasa' }] });

      await accommodationController.get(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('title_id AS accommodation_information'),
        expect.any(Array)
      );

      jest.clearAllMocks();

      // Test English
      req.query = { lang: 'en' };
      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] })
        .mockResolvedValueOnce({ rowCount: 1, rows: [{ accommodation_information: 'Info in English' }] });

      await accommodationController.get(req, res, next);

      expect(mockConnect.query).toHaveBeenCalledWith(
        expect.stringContaining('title_en AS accommodation_information'),
        expect.any(Array)
      );
    });
  });

  describe('detail', () => {
    it('should return accommodation details with shuttle schedule', async () => {
      req.params = { id_accommodation: '1' };
      req.query = { lang: 'en' };

      const mockUser = { id: 1, type: 'MAIN' };

      const mockAccommodation = {
        hotel_name: 'Grand Hotel',
        image: 'hotel.jpg',
        address: '123 Main St',
        latitude: '1.234',
        longitude: '103.456',
        default_checkin: '2025-11-20',
        default_checkout: '2025-11-22'
      };

      const mockInstructions = [
        {
          title: 'Check-in',
          description: 'Please bring your ID'
        }
      ];

      const mockShuttle = [
        {
          date: '2025-11-20',
          times: ['08:00:00', '10:00:00', '14:00:00']
        }
      ];

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] })
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockAccommodation] })
        .mockResolvedValueOnce({ rows: mockInstructions })
        .mockResolvedValueOnce({ rows: mockShuttle });

      await accommodationController.detail(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        data: {
          accommodation: mockAccommodation,
          instruction: mockInstructions,
          shuttle: mockShuttle
        }
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });

    it('should return null accommodation if not found', async () => {
      req.params = { id_accommodation: '999' };
      req.query = { lang: 'en' };

      const mockUser = { id: 1, type: 'MAIN' };

      mockConnect.query
        .mockResolvedValueOnce({ rowCount: 1, rows: [mockUser] })
        .mockResolvedValueOnce({ rowCount: 0, rows: [] }) // No accommodation
        .mockResolvedValueOnce({ rows: [] })
        .mockResolvedValueOnce({ rows: [] });

      await accommodationController.detail(req, res, next);

      expect(res.send).toHaveBeenCalledWith(
        expect.objectContaining({
          data: expect.objectContaining({
            accommodation: null
          })
        })
      );
    });
  });
});

describe('FAQ Controller', () => {
  let faqController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    jest.mock('../../src/config/connect', () => mockPool);
    jest.resetModules();
    faqController = require('../src/resources/faq/faq.controller');

    req = { body: {}, params: {}, query: {} };
    res = {
      status: jest.fn().mockReturnThis(),
      send: jest.fn().mockReturnThis()
    };
    next = jest.fn();
  });

  describe('get', () => {
    it('should return list of FAQs', async () => {
      const mockFAQs = [
        {
          id: 1,
          question_en: 'What time is check-in?',
          answer_en: '2:00 PM',
          created_at: '2025-11-20'
        },
        {
          id: 2,
          question_en: 'Where is the venue?',
          answer_en: 'Grand Hotel',
          created_at: '2025-11-19'
        }
      ];

      mockConnect.query
        .mockResolvedValueOnce({ rows: mockFAQs });

      await faqController.get(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: mockFAQs
      });
    });

    it('should handle database errors', async () => {
      mockConnect.query
        .mockRejectedValueOnce(new Error('DB Error'));

      await faqController.get(req, res, next);

      expect(res.status).toHaveBeenCalledWith(500);
      expect(res.send).toHaveBeenCalledWith({
        status: false,
        message: 'Server failure!'
      });
    });
  });
});

describe('News Gallery Controller', () => {
  let newsController;
  let mockPool;
  let mockConnect;
  let req, res, next;

  beforeEach(() => {
    ({ mockPool, mockConnection: mockConnect } = global.createMockPool());
    
    jest.mock('../../src/config/connect', () => mockPool);
    jest.resetModules();
    newsController = require('../src/resources/news_gallery/news_gallery.controller');

    req = {
      body: {},
      params: {},
      query: {},
      user: { id: 1 }
    };
    res = {
      status: jest.fn().mockReturnThis(),
      send: jest.fn().mockReturnThis()
    };
    next = jest.fn();
  });

  describe('get', () => {
    it('should return news gallery list for user', async () => {
      req.query = { lang: 'en' };

      const mockNews = [
        {
          id: 1,
          title: 'Opening Ceremony Photos',
          images: ['img1.jpg', 'img2.jpg']
        },
        {
          id: 2,
          title: 'Gala Dinner',
          images: ['img3.jpg']
        }
      ];

      mockConnect.query
        .mockResolvedValueOnce({ rows: mockNews });

      await newsController.get(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: mockNews
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });

  describe('detail', () => {
    it('should return paginated news gallery details', async () => {
      req.params = { id: '1' };
      req.query = { lang: 'en', page: 1, category: 'photos' };

      const mockCategories = [
        { name: 'photos' },
        { name: 'videos' }
      ];

      const mockDetail = {
        title: 'Opening Ceremony',
        description: 'Photos from the opening',
        total_image: 25,
        images: ['img1.jpg', 'img2.jpg', 'img3.jpg']
      };

      const mockTotalImages = { total_images: '25' };

      mockConnect.query
        .mockResolvedValueOnce({ rows: mockCategories })
        .mockResolvedValueOnce({ rows: [mockDetail] })
        .mockResolvedValueOnce({ rows: [mockTotalImages] });

      await newsController.detail(req, res, next);

      expect(res.status).toHaveBeenCalledWith(200);
      expect(res.send).toHaveBeenCalledWith({
        status: true,
        message: 'SUCCESS',
        result: mockDetail,
        category: ['photos', 'videos'],
        pagination: {
          currentPage: 1,
          totalPages: 3,
          totalImages: 25
        }
      });
      expect(mockConnect.release).toHaveBeenCalled();
    });
  });
});
