Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.11.79.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511223;
	b=AzMmW15FbrYVaGjk3vJBQ9DtkarF/LficFYVin3kLacm3CbWlPka7eLiyQJgog0yeeUx
	 RpgFSux8w1/DaznS8mcDSCgfTicIsGr2aBjPAUlpz9PJODAU185JD5aaRfVkghs1UsUx6
	 8z5Gga26N7T7KatRT5K4N9hnI4CimIfPXyGXpMouBxGwv03msOtIcO1y1QnpxQ0/PvK0w
	 iV0tqfgkGsCPr7VOih5aL4gH6rNLu9vVnOYNOdDKAqX++KCyewWYPWwqyvqM6bNOBABvP
	 P2YV8Vg/06gDz9XqQ13vwnoXy+wzUAMcV9zlmysmi8V3isKkGdi9QC5y/W2NZUdb8jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511223;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer-Info:Subject:
	 From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:
	 Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
	b=vSUFufRMjr3SDK0cx32QC11sC36l+Lp7UB0CHaGGDjrQdYqQiPB2iwrqeuvVKLQPD2H3
	 OvFrb0B6eTeJGhcLBsgilgFCde2sXdpy+kbSURsg9xI98hGSOCRL9bDhShisIG2M+qQQZ
	 3ZlKEs4XOCeJgasUQTHp3zgLYm3gZvLv24Isr7oherGCE/BQJe//mJuMrexj0qDeaYXk4
	 maTv6D2GuzYEQaWdQ/2T9orhK0l/xLCcgQvoEh+CuBYcwjmA4vfY3TlmmPdmElhl0KBw0
	 2kWADIAoT2k2KkjmqhlAoOU+FQoU6URG94tE2ljD+ifMh50lX7TCzzvbSa38xG6Ysyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hatchling.org;
	spf=pass smtp.mailfrom=mta.hatchling.org;
	dkim=pass header.d=hatchling.org header.i=@hatchling.org header.a=rsa-sha256 header.s=mlsend2 header.b=uZxozM4K;
	dkim=pass header.d=mailersend.net header.i=@mailersend.net header.a=rsa-sha256 header.s=ms1 header.b=CLQ6Xmc6;
	arc=none smtp.remote-ip=212.11.79.135
Received: from mail135.mailersend.net (mail135.mailersend.net [212.11.79.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1FE606A332
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 22:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1FE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hatchling.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mta.hatchling.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hatchling.org header.i=@hatchling.org header.a=rsa-sha256 header.s=mlsend2 header.b=uZxozM4K;
	dkim=pass (2048-bit key) header.d=mailersend.net header.i=@mailersend.net header.a=rsa-sha256 header.s=ms1 header.b=CLQ6Xmc6
DKIM-Signature: a=rsa-sha256; bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
 c=relaxed/relaxed; d=hatchling.org;
 h=DKIM-Signature:X-Mailer-Info:Subject:From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
 s=mlsend2; t=1796511215; v=1;
 b=uZxozM4KWF5Bdi8Y/h7InFTOyDKUK+WscQVzrsrr2OxHZYprDxmVz5/VtjRQdb03gDDA89Tb
 xOIfMmqecCUR76YDnFoIzWJumB3r2Ygrme/6FmJ+aHkTqtKoKLh3WTsgLP4UOIJGajw+D3fXUMe
 LMoc7kswx1kcKunq9xGu1KtE=
DKIM-Signature: a=rsa-sha256; bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
 c=relaxed/relaxed; d=mailersend.net;
 h=X-Mailer-Info:Subject:From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
 s=ms1; t=1796511215; v=1;
 b=CLQ6Xmc60NpU1t3yPx4X6NVbh78CoMNjepnBUuFnwRijclqWbfhYGxQUJtiUFyZFAqG3nzXT
 l70FSZ2/1EAcyc0rhZi7sA0soEeiskR7PZzm/bM/TbLqnftK8tO6vvl28bLQcSGUlgZKVwjfHkA
 ST8vfToiSZYPuq3XjCPibOP+S9K0W7mJ8NqjS7XcmjvH2u7vYg4wRDHlSS9TwbUnHOr0r3p5ysV
 UI5DAIW9n0hnpbbG7cdIq/WDhPm2dV/4tyGu3gBJXCM3JaMjglvrqVMHU/Y8Re+HvC5e7jo0CaX
 ENvUQ4o2hW8bGXaWoXOJfzAXd0PHyfR2zpYwesW66cwSA==
X-Mailer-Info: 10.AZlZWY1xGd.AZlZWY1xGd0MTN5UzN.wWauVHetY2ckVmdlxGQ2dWZy5yalJ
 nblxmLvJ3Z.gNhRGO0YjNiNmYmJWNiBTN4QmYhVWM2U2K0MTN5UzN....
Subject: Re: [regression] WOF compressed files broken in ntfs3 since 7.0-rc1;
 fixes exists, but are ignored
From: Senjin <senjin@hatchling.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 ntfs3@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 Marcin Mennemann <marcin@mennemann.net>,
 linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>
Date: 05 Dec 2026 22:53:35 -0000
Received: from 10.8.6.187 by 10.132.0.99 with http; 05 Dec 2026 22:53:35 +0000
Message-ID: <6b1495efae6d1bc43477f201@mailersend.net>
X-MailerSend-RecipientID: 6b1495efae6d1bc43477f201;6ad8466bcbfb5b058dbae16e;r9084zv9678gw63d
Feedback-ID: r9084zv9678gw63d:MailerSend
X-MailerSend-MessageID: 6b1495efb64cfe4a8189b502
In-Reply-To: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>
References: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>
Reply-To: senjin@hatchling.org
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

(Resending as plain text, my first reply was rejected by the lists
for containing HTML. Sorry for the duplicate.)

Hi Thorsten, all,

Thanks for picking this up. Marcin's patch is the better fix of the
two: it is smaller, handles the case in ntfs_llseek() by falling back
to generic_file_llseek_size() as before the regression, and also
covers deduplicated files, which mine does not. Please consider my
patch [1] superseded by his.

I tested it on 7.3.7 against WOF compressed files on an NTFS data
volume: without a fix SEEK_DATA returns -ENXIO and cp produces
all-zero copies; with Marcin's patch SEEK_DATA/SEEK_HOLE return 0 and
i_size, and cp copies match a plain read byte for byte. A regular
uncompressed file behaves the same either way.

Tested-by: Senjin <senjin@hatchling.org>

[1] https://lore.kernel.org/ntfs3/6adc95fc26efdd1658b01fc5@mailersend.ne=
t/

Thanks,
Senjin
