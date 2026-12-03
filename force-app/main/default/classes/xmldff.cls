public class xmldff {
    public Blob xmlFile { set; get; }

    public void callme() {
        List<Account> accounts = new List<Account>();
        String xmlString = xmlFile.toString();
        xmlFile = null;

        DOM.Document doc = new DOM.Document();
        doc.load(xmlString);
        DOM.XmlNode root = doc.getRootElement();
        List<DOM.XmlNode> branch = root.getChildElements();

        for (DOM.XmlNode eb : branch) {
            Account a = new Account();
            a.Name              = eb.getAttributeValue('Name', null);
            a.AccountNumber     = eb.getAttributeValue('AccountNumber', null);
            a.Type              = eb.getAttributeValue('Type', null);
            a.Industry          = eb.getAttributeValue('Industry', null);
            a.Rating            = eb.getAttributeValue('Rating', null);
            a.Phone             = eb.getAttributeValue('Phone', null);
            a.Website           = eb.getAttributeValue('Website', null);
            a.AnnualRevenue     = Decimal.valueOf(eb.getAttributeValue('AnnualRevenue', null));
            a.NumberOfEmployees = Integer.valueOf(eb.getAttributeValue('NumberOfEmployees', null));
            a.BillingStreet     = eb.getAttributeValue('BillingStreet', null);
            a.BillingCity       = eb.getAttributeValue('BillingCity', null);
            a.BillingState      = eb.getAttributeValue('BillingState', null);
            a.BillingPostalCode = eb.getAttributeValue('BillingPostalCode', null);
            a.BillingCountry    = eb.getAttributeValue('BillingCountry', null);
            accounts.add(a);
        }
        insert accounts;
    }
}
