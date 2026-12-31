Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690611;
	b=W856KOsSarTD6CRuKzEFOyKoDY3O2cvi7Nnwni+SXgnjVpCxiOq+pBJjiVpDfuEIF5kO
	 ST63aXJDVEFdSD/xqXqGUx5CIyXJIHSaGB1CHopbAvIboH2iW7XrBUN4HE/yUp8QvhCw6
	 C05w+EMis9T1UNC0ANlz/AzI/nsp0BYCNt444AaC63LoyWXyl2+dnfAdNSNdhaSQn5OQq
	 9V9vAWrHUogn/6z6WFYOq8n11xnHBh42gUcaRS5gSlXY65UiAZnY9Xfue9hsNGZJcNZkl
	 qylWVyZ6FHrBQh2hjxQ1tBNd6/dxMemwjFesyw9wAYnbwf8l6IwFm3ZTlTm0v/cm2vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oWGZLYZ4tsEOeZDkG7AuVkvGcZinjeJsKgq76F94cZA=;
	b=OXctftJ/JNIpEXNhNxcges5Eq4fEfdvuitzs+ogBPvXJkK1ekg/H02mYbuBkpCsC1X8+
	 bzjw7sn3AImC/CXFaD6iP1nwCoMELEyXReHQLOYfbtBeGccu+M2CONfeF45maIDMH1tp+
	 r04ldX0e8GWQ+zVOv+6evYkY19LooLUFvnrCTcHZ2RwQYaK0pxlTWuwWubODRQ6AyarBi
	 GzQVbGyeukU4kjH6D0q5uCd1TONGOXzxrgLjLgm5z/lGMxDHv3EJSPNVdpiikEP1UJdQu
	 6R95LlqaXdu8I5PrQav+lGQMNqsqsCDG6GvIgUtNc2SakiQKjnww4y1irz0NLKen+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG+z2mlb;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C34606A683
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 04:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C34606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG+z2mlb
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso12060808c88.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 20:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690610; x=1799295410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWGZLYZ4tsEOeZDkG7AuVkvGcZinjeJsKgq76F94cZA=;
        b=xG+z2mlb8fdTn4jiMfNxKzRy+gSrL/jyKn1aTTzyBvIXbQCQHi2Fc0JW62b0ueTpFn
         z4kHWQNKYDxxCXoBfdVrt/Br2G2meU5p0MNahkKFlWKGW8qIuKztOvcFq6tsJHTHsUHs
         D+j/Eyj2B0R/Wt18v/fGiVnicV9S+18LpVG1zuy0me2tJq3rxldYZskGjWx7KnLHWsQa
         mCg3xypcbPcI5S2/fexXq7m1EtLC98MsoMCBRXa+kjSMfR+oeSyLmyyuGmsa9wcXypxS
         u/lIe+yUYtPXCD0H1I3H9KF3ImaoTtBUvURneP8pPpAPblOhArraKmy2lkAQl/mpCxGF
         6t+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690610; x=1799295410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWGZLYZ4tsEOeZDkG7AuVkvGcZinjeJsKgq76F94cZA=;
        b=sRZiWR25YwhCH27UaFPBQelpN1ELrZsrmtTVK7Uv/WpOTzsJSsPmUDPmQ+LO5KuoJ3
         pi3ZmySecDj0mTdx3sJ6ErDwjKFCyfzNQRIAnLBg8wn4siD7oHafzqutnxLR5Vib+fCK
         PIWh5syn9CqHjfjyLMN+71O6QNQHisvhSC5Rm90I+2TFqaj5AzoMuKZJQRx796QjoI5m
         UZTdmG+fVLnB+A6qdxXWMeEU8eGtEo8UEOpSgAKWWzggzL/vhCgPNgSs0xFx+fs0KRSB
         6rtiFZoI74rMASdQ8nLp7ciEyd/hxIsi3qFxTnO8E66YJq8ON74O42min8M0m4Ko5HOl
         Jpkw==
X-Forwarded-Encrypted: i=1; AL+hErHsgL/6lGhnsTxikjH2eG/OuN/Hw6QZREpwJhVVVMSQLNTvvwUyQkEeIXdv7zi1RoOGEZioSR9k/+gXkQZQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHtunZLWmjrw0XD9Q4k5+5tfsk/TaHWBjvL5i8/yE/lAuIYbPAT
	Zzs8xm913/6zyFesCeAAO8VN8Q785ahjOQ7TJi95fulX6JKmlAWFXhR7
X-Gm-Gg: AZFdTZe0wRuTOwRM/WjW7ZtndWDjjCHWdsvmursGBGYvZiZFsMpGrAMb2cUTfbE+wnk
	Kj+tcN64PvfDTib+MqTHRFEQzNPJklsllcx59DUm+S87ECLVntUou+KEnvtr/muSplbRZlmkjzd
	Hwx7JdrcpSb3JkEyhUMILiifZM16XT/D9B3S1GTU0KhpXxPGG3P9Rot+PD+vVIFoKhZo7Og/QFV
	+csijZ0OVRZ2XhQOj8BaG2jrSTM8ilBAlAWF3wqh6XEV1/QpyFJ5YIkbQHOro46+FfrPkLbEOE2
	mksIHCUnapSxziSV08oaxvIDlP2Z/RNlSHdACr0NVJJtmLC+yfWWy4WQ2yc4eFv0us/Lo2caK+r
	n220bcu3769aaKgaPyH9PTNmmy/GcGhw30XFEXC/cQAU1zfaE59K7NyYQSQIUa8ZNPHtpm4W86/
	BcH2dTe6JWa8WPWsIZUCezpZU+dvVe25I/qVzXEHf4aSkWKF2yXZUrsqBDJ1cZdbD+6yuiMW5lI
	l00wNSGTR+kMAq/hyobFpB1hfJYN/T+uL9ZWbVtG2Yx/P9yau3iyVdYXxM4kraenUyY3XlX+jGR
	9MZ06nzn96ldf3QcDb0mk49BBGeQvC/8Gm2zxhTEuci7fx4eZRhClnYDRZ31nBgpTNi58Pfjq9i
	CytDUZmJcl60VNYDPe9smu9mReJPLKsFb2TgLye9rG2hgji0=
X-Received: by 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1c9b8187e34mr27852753c88.12.1798690609729;
        Wed, 30 Dec 2026 20:16:49 -0800 (PST)
Received: from DESKTOP-2E8F1OB ([2804:1830:101:301:a8dc:5da:b77:82ec])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm100474818c88.3.2026.12.30.20.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:16:49 -0800 (PST)
From: Davy Felipe <davyfelipe34@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] hfs: release allocated blocks when extending a file fails
Date: Thu, 31 Dec 2026 01:16:28 -0300
Message-ID: <20261231041640.566-1-davyfelipe34@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <735f1c87434956eab5bde1fa3ec9d75d3a0b6c66.camel@dubeyko.com>
References: <735f1c87434956eab5bde1fa3ec9d75d3a0b6c66.camel@dubeyko.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Slava,

Thank you very much for the review and for testing v2. I really
appreciate the time you spent on it and your explanations, they helped
me a lot.

Yes, I will check whether HFS+ needs the same fix. I won't be able to
do it today or on January 1st because of the New Year, but I will take
a look on Saturday or Sunday and let you know what I find.

I have also noted what you found about the hfs_file_truncate() leak.

I wish you and your family a very happy New Year!

Best regards,
Davy
