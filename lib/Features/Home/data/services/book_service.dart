
import 'package:Bookly/Features/Home/data/models/models.dart';

class BookService {
  static BookVolume createSampleBook() {
    return BookVolume(
      kind: "books#volume",
      id: "zlbSBQAAQBAJ",
      etag: "1zdj7W3/0DU",
      selfLink: "https://www.googleapis.com/books/v1/volumes/zlbSBQAAQBAJ",
      volumeInfo: VolumeInfo(
        title: "Introduction to Programming Languages",
        authors: ["Arvind Kumar Bansal"],
        publisher: "CRC Press",
        publishedDate: "2013-12-17",
        description: "In programming courses, using the different syntax of multiple languages, such as C++, Java, PHP, and Python, for the same abstraction often confuses students new to computer science. Introduction to Programming Languages separates programming language concepts from the restraints of multiple language syntax by discussing the concepts at an abstrac",
        industryIdentifiers: [
          IndustryIdentifier(type: "ISBN_13", identifier: "9781466565159"),
          IndustryIdentifier(type: "ISBN_10", identifier: "1466565152"),
        ],
        readingModes: ReadingModes(text: false, image: true),
        pageCount: 606,
        printType: "BOOK",
        categories: ["Computers"],
        maturityRating: "NOT_MATURE",
        allowAnonLogging: false,
        contentVersion: "0.2.2.0.preview.1",
        panelizationSummary: PanelizationSummary(
          containsEpubBubbles: false,
          containsImageBubbles: false,
        ),
        imageLinks: ImageLinks(
          smallThumbnail: "http://books.google.com/books/content?id=zlbSBQAAQBAJ&printsec=frontcover&img=1&zoom=5&edge=curl&source=gbs_api",
          thumbnail: "http://books.google.com/books/content?id=zlbSBQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api",
        ),
        language: "en",
        previewLink: "http://books.google.com.eg/books?id=zlbSBQAAQBAJ&pg=PA27&dq=programming&hl=&cd=1&source=gbs_api",
        infoLink: "https://play.google.com/store/books/details?id=zlbSBQAAQBAJ&source=gbs_api",
        canonicalVolumeLink: "https://play.google.com/store/books/details?id=zlbSBQAAQBAJ",
      ),
      saleInfo: SaleInfo(
        country: "EG",
        saleability: "FOR_SALE",
        isEbook: true,
        listPrice: Price(amount: 6606.78, currencyCode: "EGP"),
        retailPrice: Price(amount: 6606.78, currencyCode: "EGP"),
        buyLink: "https://play.google.com/store/books/details?id=zlbSBQAAQBAJ&rdid=book-zlbSBQAAQBAJ&rdot=1&source=gbs_api",
        offers: [
          Offer(
            finskyOfferType: 1,
            listPrice: OfferPrice(amountInMicros: 6606780000, currencyCode: "EGP"),
            retailPrice: OfferPrice(amountInMicros: 6606780000, currencyCode: "EGP"),
          ),
        ],
      ),
      accessInfo: AccessInfo(
        country: "EG",
        viewability: "PARTIAL",
        embeddable: true,
        publicDomain: false,
        textToSpeechPermission: "ALLOWED",
        epub: FormatAvailability(isAvailable: false),
        pdf: FormatAvailability(
          isAvailable: true,
          acsTokenLink: "http://books.google.com.eg/books/download/Introduction_to_Programming_Languages-sample-pdf.acsm?id=zlbSBQAAQBAJ&format=pdf&output=acs4_fulfillment_token&dl_type=sample&source=gbs_api",
        ),
        webReaderLink: "http://play.google.com/books/reader?id=zlbSBQAAQBAJ&hl=&source=gbs_api",
        accessViewStatus: "SAMPLE",
        quoteSharingAllowed: false,
      ),
      searchInfo: SearchInfo(
        textSnippet: "Arvind Kumar Bansal. traditional input-driven <b>programming</b> and event-based <b>programming</b> is that input-driven <b>programming</b> asks for some input, waits for the input, and then takes an action based upon the input value. In contrast, event&nbsp;...",
      ),
    );
  }
}
