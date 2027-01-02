Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798905851;
	b=hMFECKrTuGTpbVAcfXlIxZ3hNSxXGCrsnpbY1skYEyl7ya9MTldyNnFbQKNlw/znQtdQ
	 ud0CGOVGc+Yig+jjbnx3N6mbMjKcr9LNW+2WxUs8+P+mKlkb4qIyCfV/gMjX86ihu1Set
	 HZy2lORAvPQcbUnpSzmRfHAdX/7cDZleaFgogE4hHiRMT/kGoi1gU8QUlPfl9I2fP+WTD
	 UIs+Cl3LCwlYmurJNsYm0MvQ/adqW6y+4nJnCkaFgDMYfRjBSypIMFbpNmjF8iYrLyRkH
	 9oivWrgQFJo7Si3ddGQqVIixGmoh5lI725onhgwW9JEAoHObDEl7SmP9c6Ln3cuNBYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798905851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rhHQUPbHvCFmyxBKqzzU4TND9S3oytTmykIAaGkoBrw=;
	b=c5sPSDRhZ+vIbTaBPfkTsinetY76Q7xon6tvrcGjrC4L6uE6A0OtHEQXhp4DK2tRnHD/
	 ZuG06cd10K6BN+Kc6KVg/pz7eXfDgkCVHezj9AfggKOnBGrtO3VKxV5D/GKd/CbYM85+g
	 8UPeEYIYvwBNYXWQBjiKBd5U8SgPtLwoqZgEEZaSgOp0bHWJ9qj0vfHBxKTKu7f2sHQlf
	 U+WfgI+/uz6kGIyy5GfJYRkZghWA3xN7wlKgNw55BCqfQgRJrIgvU7mWCi3y8IyiwQUBS
	 J60XXkhYjKLaLd9uHAbbATeJwvuqZ+sNvHjT2FCRnPe7iPHyBxVLBONATMJYZmHceXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJO1ASGS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDA7606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat,  2 Jan 2027 16:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJO1ASGS
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86653b3fa1aso3451607a34.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 02 Jan 2027 08:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798905850; cv=none;
        d=google.com; s=arc-20260327;
        b=E+0bCywfVYvw+0Ca2f+VaKu7N5tsER4T61eOC3BFmT5YVXzraasq8q+s+TPoTxy1XG
         WLRfpdWknv7WGQrTUovPg4q19GmwL5vFxiduSuvEhO5WtkF7sg7CH4Llkf57T8Sua1tL
         PqljeMfD6yLPlfRLmOv7ihDDdSM9I91OXnnJSBTGnoVbFxCCAioeFxHhYUe4t7VLsIlN
         cTN+YtUp/Lh4/zLCFesHGQ7sVptRaoA4vlyflcvqTDbYTskor9o5S0+aLPxInzKsTj7o
         9/YL21OM0n0HnVskT1s3yJgM3aInYx7ewui8VFK1CKQq3xTswOF+69oZ+aGBHUGJ7QSk
         edGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rhHQUPbHvCFmyxBKqzzU4TND9S3oytTmykIAaGkoBrw=;
        fh=Kc5rbmq79ffi/HhIcXveWBndoYYqBTgVj4l4L6F6cqM=;
        b=qSB4k4H9vj9nTa1t6zFIuQiIXgIQdhE8lWMFMXZ8w93EvTp+TTUf3fn4QRSTcuBdFp
         5JlSE0KspAf3ZZDORnakdCc/C9qhf9JzdJyJAfq3RQVcb4EwUJ03j3p75uMRyhK852gU
         8/Tq4wpLsQFzaFzm5cWGTWSaUDZ+STmeJglV//HBHtA2z69+m+WRkz4oCWZqPMJ3LeDl
         JBfCrAFd8KFNiEQvOZrxzbWGMP3YaxT8GkI/NSORpcyJZXwe7mYjzv++PEjJWAPx42LY
         X88bbbJCXY/jqBbs17MbABYctU+YkEKoVusWJW83XSjMMdW7HQVz8OLbNEtMFaxbDJX6
         QKcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798905850; x=1799510650; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhHQUPbHvCFmyxBKqzzU4TND9S3oytTmykIAaGkoBrw=;
        b=gJO1ASGS2XDE8Ui3iAQl1weqL6JnyXEl7QjkgLikbeNMUfJQ2e1yo4sbEvBSIAnj0i
         5pruuAjczSuZZZqVYi4u/7f9932ckqdC9F/kePbBm7NkiANZwJIZc64UMfie8BK3NQUt
         uM6r/qqjiQFj1oAAbjaAWxCaHzv8TR82kVPm4H98SqgefrutGowCr+brjrWboINtjIUm
         KK3vXHnlx51I6cIqs/+AddD5AsZWQrD6cJiA7ut0zNIvDLuHY0P2ExgADcig2Ex1A02l
         RQAgXgveOqvD5BWLhCiVz/ntyKg0UQnnC202bJW1T+L60uqsmEVRtnC8ZZ2PWvSBNO5V
         Tu2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798905850; x=1799510650;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rhHQUPbHvCFmyxBKqzzU4TND9S3oytTmykIAaGkoBrw=;
        b=ULzRREJW6x10XLOMqrhtD8DfQQJnDhIAwTPZfeNXVzTqfm/4PkVs9VfANBZ685tjAE
         70G4PdJcPNPTsLLSoL3qH/gGp75NC8yBqNnL4swmnlzxAKKfXL5G0n0QE4dk6UqYp0M1
         e8QruHRe41xi+6S0igI0BPnJ7VIV4msU5sKidemjPYk6H1UckPJAgHIE6Mk033gpQ8gU
         0OI4xMqHdQYHu7zhGgdR8S3xWLqr28/OlbOlox4KK6hDdTXSBs1dsqSimIMeZMWudpJb
         5TFfG4GLlCePa0oYDWmlZIhYDWY5Wm42govnbxGZjkwWBMj1XtcvwRqHPcRd7WqaEbx7
         sDUw==
X-Forwarded-Encrypted: i=1; AL+hErFUNAUXEHvsgTtitIjedoEEwk5DEfl/Vqi7rdcsRuVfJCeSBSgklak49T0pQZy+d8wGiyFxclviDbPZH4rF@vger.kernel.org
X-Gm-Message-State: AB4q+uEvADt9B79VcDNO5g/Dwtarm79ITTEjajZm9kYXR7WyjGGrrSQp
	c8UKgEIPPNM9RMu26MytX/5YVLWpls1DKIzjm3FtgYZBwUlKia2COU8KlsqZ6qci1Eo8BLVqCZn
	u4LxkwMQMBYmboD+KPXBXHbXhw/TJKsekoi0LW+YDew==
X-Gm-Gg: AZFdTZfUGcLC1XWDu91vKje52RrOXoyY0ktWpNRx30cY4wFrKrDuQr7joKZsEobQbyl
	J+7U+37PUMuskR3glGsnADfe3bUudL+Sk8v86HGVQIf7Cwel9Dz2rqbsHapH2TnMqwlLjbFYRxR
	19a2L+RanBH90dpmyVcQCCDVJVUPBtIUojkh0w1vd+EFmnAoLehq3fZ53SuVHXaFAGDIQRcL5p2
	5HJotV9VMS8wQfYtI3mQDMXQhbvcJUildhwYKEyU6wL62ZkA6CiqnAYtc4fOwgXPssdbJuLke6R
	htDet/wP79RzskyWHZ7f2jmoIpA7KSQhFyFVb2jlWPfZS2Z9vEo78ZOgOL+VWzu/7/jUwgDLIOC
	d442OasaDWXYoXafONt+grr45P3snkUKJgY6fBBCCSsH4bpX0N70s3i2MRx6TGEtsChtPv00pFE
	svqw==
X-Received: by 2002:a05:6808:14c4:b0:571:ceaa:3e29 with SMTP id
 5614622812f47-589988aaf60mr27492274b6e.0.1798905849983; Sat, 02 Jan 2027
 08:04:09 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270102052739.343755-1-ejsusalla@gmail.com> <CALavJQEp45ste58kO133uiGTwzF4TNWqSJr7fQT6M4DMgBgCJw@mail.gmail.com>
 <CALavJQG0X2d7sbRYrdWOX3nB=YR5nadVBjiNPanfxB5adEsgPw@mail.gmail.com> <B5979E3D-2A3A-4587-B46C-6DA760C10E53@cantab.ac.uk>
In-Reply-To: <B5979E3D-2A3A-4587-B46C-6DA760C10E53@cantab.ac.uk>
From: Eddie Susalla <ejsusalla@gmail.com>
Date: Sat, 2 Jan 2027 11:03:58 -0500
X-Gm-Features: Aa3M54qbis_DrgXsNNwO8hBG1VHK6-l9pdJmTRt7ToZjzts4ighK8bfxKouvj2w
Message-ID: <CALavJQE5Fd8_ToQZMSa5rz5JzAjLQ_OhgsNXCmnHD2GVbf0MAQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] xfs: protect direct-I/O mappings during CoW
To: Thomas Xuan Meng <txm20@cantab.ac.uk>
Cc: "cem@kernel.org" <cem@kernel.org>, "brauner@kernel.org" <brauner@kernel.org>, 
	"linux-xfs@vger.kernel.org" <linux-xfs@vger.kernel.org>, 
	"linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, Jan 2, 2027 at 10:44 AM Thomas Xuan Meng <txm20@cantab.ac.uk> wrote:
> You found this problem independently, and the cover letter of the next
> version will say so.

Thanks, Thomas. I appreciate that.

> So it would help a lot if you could run your tests on that version, too.
> I'll cc you when I post it.

I'd be happy to run my tests on v2. I'll reply there with the results
once you've posted it.

I've also run a delayed buffered-read test. It reproduces the bug on the
unpatched kernel and passes with your v1. These tests don't cover your
atomic-write changes. Claude Code assisted with the testing.

Best,
Eddie
