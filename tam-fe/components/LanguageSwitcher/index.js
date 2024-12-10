import { useRouter } from "next/router";

export default function LanguageSwitcher() {
  const router = useRouter();
  const { locale, pathname, asPath, query } = router;

  const handleLocaleChange = (e) => {
    const selectedLocale = e.target.value;
    router.push({ pathname, query }, asPath, { locale: selectedLocale });
  };

  return (
    <select
      value={locale}
      onChange={handleLocaleChange}
      style={{
        padding: "8px",
        fontSize: "16px",
        borderRadius: "4px",
        border: "1px solid #ccc",
      }}
    >
      <option value="en">English</option>
      <option value="id">Indonesia</option>
    </select>
  );
}
