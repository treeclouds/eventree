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
          padding: "4px", // Smaller padding for a smaller select box
          fontSize: "14px", // Smaller font size
          borderRadius: "4px",
          border: "1px solid #ccc",
          width: "120px", // Set a fixed width for consistency
        }}
      >
        <option value="en">English</option>
        <option value="id">Indonesia</option>
      </select>
    </div>
  );
}
