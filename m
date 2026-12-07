Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648601;
	b=LjIoWQx0+m9j+7kXpqisqQtcrEU34TyWaGoNhGF3/hssTWM8W71ThTfKPhhsAaqn8wZe
	 JCfhrSR2EHQasVIXcVidHNtqNFPcYwmRHQW1nHT6/HUyQHS1N/keBi9PSRXiqwhhyUvNp
	 r8oooFhIcadkRDR7kB8bG6Xw1FaypQp/LjxwpdzeLCMtGZNe4BFTewv5jAfgXy1OljdC9
	 X+rovHPjq0IA5a1IiwZdjx0cLc43Uup+372GgRCowSrCKZejFMIAfoGZRHM0fjzPbeV/K
	 pH3F8dS5A2mJi41NvkgZHO9vUVMPOO+iUAF8W1QAsMO61mw1ceudvl8bDvdMIgzohhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vkWDdhsM/rjjF8oEYusrtOo7yRRV20koQ07QW5Jqtyk=;
	b=xhQvrqnhoLQwUjLFjkIW09elrB8UsGwNyhZ8oa+teUq1vXfUvm7DGIbpjH3PehRIA9v2
	 VUeYcYUvaCirY0Cl8e02W2mTyYWg1yjh+9f8e9qfikDoctcMA+3WrwTs6zGPgRHmlvkbY
	 Z1RYkuyGFb7O2ztsDfHm55PXY2dxmeAp+/RNis88YQEjPLpXOptqfK6ZAUvvJKRBNCNYp
	 Rt8x0rzU0rCRz673F1ADnhjyLAcjh4Cg9L/2VO1fCBUytpoGmTA29Bw6dRHOyrn/MCEhg
	 +NPU8VOzktDBGJWCrgtuhlOBaCnebWtnUOt/586dr7KPzahFKY+B6PxR34vGBvpO6zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="APn/TBlW";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C820606A335
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 13:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C820606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APn/TBlW
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94999a08973so293864185a.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 05:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648600; x=1797253400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkWDdhsM/rjjF8oEYusrtOo7yRRV20koQ07QW5Jqtyk=;
        b=APn/TBlW9/OB7Y8dlKmqHHsFwo9JyXyhvFn59WqcPLmw0+KqwE/R8No3octH4vMvhg
         olErcmLo4797JWnZeoB5QCiADGd1vtRwLFiuMrLBaEDwMkA5maFFbOJeUuG011bsiAwi
         0QOtR2nOYer766n3ZVsUG0Aybd57nANDoVNUINYSV30/Dx9g/u585ybC8WzsTMk0NE0H
         7iIBZgbDKlp2wwbqMp/wW1EOp8msaXK8qDe5VVugsntGqc1Z6l10348QGNA+9FlyTdEz
         tcZVATbYhJte0/1tZNTf07QCw0xSN+aNGTIjLFWsNgHTIR2vNKWRF270+axeyI46tKmy
         uzRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648600; x=1797253400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vkWDdhsM/rjjF8oEYusrtOo7yRRV20koQ07QW5Jqtyk=;
        b=wTljA79wh/W+LZDiho2Rue7mIbkL4MrQmxY3w9+cQpbZExS8Lu59Gcgabgrft3IPjQ
         ifW2id6xNR9FvYJ6jA73khKipjw7SKoJHf8vE9tmWrQ/6xhJnYpTpt3yIZhH84Ftat3N
         S3KiC0ChxeZCZZ9+41VXg4vqDVN803SIQb/oojlEw8OYub6fVhc49gfeI1NiTyhDtq+9
         JN9rV1GkCy8P7ZdaEFUbvXSSLdGgyW4qeWuCZtg6j3lLkbqmSufQUWig+2yT8aKVdG2f
         ej9Dsa2dTvvmUFelkPqc3VHI/j4yKKe7u3d7dzCbZLCFIvKj0U8JigaJ7k3v+se5fvM7
         azWg==
X-Forwarded-Encrypted: i=1; AL+hErGfeW+Zq92c7ZNBngeSx+OBzStgcMRKqEZ3VRAkTqeM/43qHyzBVTxZ3mH3b2gn3RxD8WhtkQb8PZvfhWzO@vger.kernel.org
X-Gm-Message-State: APuU4Z9uroIAoHvjE2KgTWK+kxYQJ7QsvN6cute+VfvJJO6iXAfH74s5
	qHd8bb68zMFAM93odb9awaxXz+qBri2fTr6s9ut0dQMg4wpKN6QoN+g7
X-Gm-Gg: AZFdTZf4/f+Bt8hJ/Cnp6hcESZ0A9OGLogM/l08A9SlGleEBopOi+jYo1O8pY3YRZaB
	a856TB7O7fIaLeL7XlktFzm/gjrdH7coL+SMj78jeUm+fqMbSWIgq+X3Xssru/pkPg4YZEjTSZB
	aPP+o6Zz4Yg1WO70nD1xhbLYTSRTIKIFW0BjgNBFnS3sm65PxtioS3kzWH1eYbOWFSFS3Surybu
	vBYr3yOVhP5PrfWWV7AqI3H3RY5nVt/oCcgOkEZEdn4S4Z36XjT5kCUFnRPRQpCfvOTzpsHWsp3
	wWvqkAyzxSBsKcJ5tPgcxWxVdYerVj+sZ5LGDIznsPiTlL3dVHJSlAuWVa6ODVPdzwP60hbiwFP
	DjwZwznaCh7x6B2gfVY8MM2WjVurIVTiTf5FRosk5dZNhnCHOrusq19dCydXWj/ki0uaWTIIpA+
	GrqnW+Oui63Z5riv83X/YgoupLu+pftttdm0BcUy5NXK/oTe1fQrCgIlNC7ERK6hB+2CR2Oovr1
	jFkvrRydBPWyLyYzKEZnN2xOMG6Od8sYcxlWoQVPpo+u3CeezRAqGsYd/KoP7RI2uN1946yfl2u
	o3m8FbIkJxOd97WL/oKkNMbRTTlbT8lIFQHDGyYkXnGDGqw=
X-Received: by 2002:a05:620a:4451:b0:949:7572:e76f with SMTP id af79cd13be357-94a827dd6admr1454378385a.46.1796648600437;
        Mon, 07 Dec 2026 05:03:20 -0800 (PST)
Received: from Gentoo ([145.63.172.185])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4eba7asm926861685a.28.2026.12.07.05.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:03:19 -0800 (PST)
From: Bhaskar Chowdhury <unixbhaskar@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Cc: Bhaskar Chowdhury <unixbhaskar@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] Added BUFFER_HEAD help section
Date: Mon,  7 Dec 2026 18:26:32 +0530
Message-ID: <4d1bedd54351412c1d766958ef491b6ca491ab42.1796648184.git.unixbhaskar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796648184.git.unixbhaskar@gmail.com>
References: <cover.1796648184.git.unixbhaskar@gmail.com>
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

Rudimentary verbiage of the purpose of this variable.

Signed-off-by: Bhaskar Chowdhury <unixbhaskar@gmail.com>
---
 fs/Kconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/Kconfig b/fs/Kconfig
index 7a29ad91dd27..c57e2eef47c5 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -31,6 +31,9 @@ config FS_STACK

 config BUFFER_HEAD
 	bool
+	help
+	  Linux uses buffer heads to maintain state about individual filesystem blocks.
+	  HEADS UP Buffer heads are deprecated and new filesystems should use iomap instead.

 # old blockdev_direct_IO implementation.  Use iomap for new code instead
 config LEGACY_DIRECT_IO
--
2.56.1

