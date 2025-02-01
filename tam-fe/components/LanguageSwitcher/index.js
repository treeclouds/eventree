import { useRouter } from "next/router";

export default function LanguageSwitcher() {
  const router = useRouter();
  const { locale, pathname, asPath, query } = router;

  const handleLocaleChange = (e) => {
    const selectedLocale = e.target.value;
    router.push({ pathname, query }, asPath, { locale: selectedLocale });
  };

  return (
    <div
      style={{
        display: "flex",
        justifyContent: "flex-end", // Aligns the content to the right
        paddingRight: "5%", // Adds padding to the right
        paddingTop: "5%", // Adds padding to the top
      }}
    >
      <select
        value={locale}
        onChange={handleLocaleChange}
        style={{
          padding: "8px 16px", // Adds padding for better size
          fontSize: "14px", // Font size
          borderRadius: "22px", // Updated border radius
          border: "1px solid #DBDBDB", // Border color
          backgroundColor: "white", // Background color
          boxShadow: "0px 1px 2px 0px rgba(16, 24, 40, 0.05)", // Box shadow
        }}
      >
        <option value="en">ENG</option>
        <option value="id">ID</option>
      </select>
    </div>
  );
}
