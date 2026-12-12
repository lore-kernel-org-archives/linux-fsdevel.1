Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077049;
	b=V5+txO8jURJcPaiCOKqdYUw7C/1t4Xd+xzXghyD9L58irG1VZw1KJ/6Mzhr/UBI1iO7n
	 J1b6EtaWevP/T7XAOOHN74KRJ4TZCa+sSt3Fkla5ixPzsQ9w9RnTHAImmMdYYuAzRcaKK
	 rYTo1P0IkDB8FQ3XBWoK4tGuHRlb9QcZrQjJ4IdrWXK4aw3Wg9ITToQPw5q5HCFFBHzP4
	 Oz8AnHbQN+r/ZfhMnSePVOR6bmbajZf7goGhlIACBxRpoh19kgH3PbJGr94fD82im6kuw
	 o71kPN0hoeq0LSIZ9Cz7u9NlDlqvQsgCPaFgpscBM/zvjBRrqdYiEXw8VzNg+Wo5x9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9/JBfkkAHuHas2CenBbcLr4A9m85Op5f5X5xft3Uzao=;
	b=Ako7VGXJZiAgsBZ3VdlQqnGmVQ7GWFAacIi9j1tSTXb9o9f52gpt/TyqHxqsUOnyRYyM
	 dBacH7PZ9zaBWR1K1Vv+YBeMRyqrV/l57rXBILj1o8TPY9Khtf9wPNBWAhuzrT7ruvaUE
	 Dd4P0ljtjbPJp/MblzUZaAu8bmdR2NYuuOsctAc6OTBjNHCxzZnxiTqQUUJ8kLlgsFrMu
	 OsMrpYJY/if7f55KT/SF2L49Z8viiE7AmAXnsS29g4sXgHI3cSnyo7X0p39vwHNc3h2p0
	 RpL2+TBwBWdeYzjoAWir6Ay/fqKTOLt0FOfepbY+BjrlIncS4qhCPRwKLRhFMbLNh9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO1kM1LH;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC28606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 12:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO1kM1LH
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f4b1592265so606925ad.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 04:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077048; x=1797681848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/JBfkkAHuHas2CenBbcLr4A9m85Op5f5X5xft3Uzao=;
        b=CO1kM1LHSFjxL1jgQU6x9b/ZSpJQHTK/qswSkapUkR5DZ/KNohEz5cp8ZKdfPyFTip
         uQCJknBi+j3KVtWixFEHrf7T4BfPJdzT9ZZqMXbdi3kY0dhqSPla9xV3qwT4QFdCgsa7
         wo0AKHqYtynWJF7bO56mfy2L38HtloGP7T1Cl4frpnS5WiwrgavhZhtYcl7CITtnCok7
         iYmB6UauokcI/MZ40e53wK8SaAYYEFYeXEu4Jhe9U6hov/6MfiERTG2/HsjJoUh5sveb
         2La/YjvEXS2aNBlXd9HSB//Tv1aCowW2+h7v6nVTISO77UFDJkrbMTPRNC+O7KZltpw4
         kJrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077048; x=1797681848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/JBfkkAHuHas2CenBbcLr4A9m85Op5f5X5xft3Uzao=;
        b=iwRYuNRhB2oc1qB++gPimdEP4I7OCKSSsh0Jo+ShWGoYa8l6/CtFrlMbkHqO2IBa38
         RoXWFTWepVjNquyNEqd5fBelSiKZovOZY4FZOw0dzlgXJSOPrFmyX3n1gAhE0ov9T/7O
         3jmiFkJaKrA0JEXBU7T0ywMG7A+SIyqU4yAvz2fECRFckLvBl3RnYQetXuX9/ZiqETdR
         ID23dP3QNclq15dbDjv4fsWF9VhIZv/5iPkMrRzaj1n1KZAde7wNhq2IGzzYZlWcjvPJ
         15OqhAr4R29hgChOgK32tUOkI2ooaUpuThILQHipT7UQScy49vLzgUkzToBU3AQUA+48
         qE5Q==
X-Forwarded-Encrypted: i=1; AL+hErHlG/GBogWCYQf8trNL9vLo5fh5g3WhqpuW2/dR6eFlrtABGtTR5Q0PINa/pLkQ07YUqcOkjkBczrPifF7h@vger.kernel.org
X-Gm-Message-State: AB4q+uEwDcdXUanO+UiJ7H+v1HyoIgzF0ZiRdfwhvrYtJeBlBlb9dHza
	vl+JZUTz4BZlFzUK7xH8+MEnA9Hq5p8LJKbhk3y2uuKcDzwhhX+aAsD3
X-Gm-Gg: AZFdTZeYbDSVqgMPGEHorolqrZV0LVhGCxm2nySZHqDpu8dcSmPls6Cga4QiJHcGwZC
	Df5Qon/kgi3XvlzROsCVKbn44+/8DzMMYOsEkqlRpmKmL/PKBnA2GBnRFPFQDrAkFqrIIyJFDaN
	r1q+z9kcD3uGu8WiCZToBI4s2vo930f5B/vjSkt1d/DzlAoye3n1BP4eRo+ps9ZV7YaSMKzhW8H
	LnhVk1E6Dtr1R8paiOtquaniyTIxrFIEddy8xSYR0dAZqPNIwgNo3UR6N7e8tSKb8uFFAnbjIBt
	vs36Z0U087PEMGEh/IKvTlG97RWG2jZof4qjHRJ+B1Fds0fLXglsLXr2ZR/GwQl1gFCw2WasLdj
	VUWMuaR5HQGycDAYFc1PtvEsDOXpFJZ9SM/lMRj1x9AJ2Q6O/oqueC92B2CtCxg9WkEPfKsRk/E
	Kxc44JC5C3l+0Jx6kM8Xv1rAdx21EkmkFLxB4gDVzwFjNjMGqqPuaIPHqP7OyICBGtk4BFbGNX5
	I+r1UW/cV6a14zRrBhBhMI7quEpi4maGzmcY++QehuVRO7R0EewITPkrkMTQ5itACGiXS4A7jeL
	J1gPIJkS0yzuWiBx3JjyErOOA9lQ6+YfFNjThILLdAGesw3odWetAJqiz53Y4HQQzS8=
X-Received: by 2002:a17:903:160c:b0:2e9:5c55:c472 with SMTP id d9443c01a7336-2f49f558fc0mr10958635ad.42.1797077048040;
        Sat, 12 Dec 2026 04:04:08 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71b69sm1902125ad.47.2026.12.12.04.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:04:06 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: svechnikovstanislav8@gmail.com
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	Jonathan Pitre <jakeld@gmail.com>
Subject: Re: [PATCH] fs/ntfs3: accept $BadClus:$Bad one cluster past volume end
Date: Sat, 12 Dec 2026 20:04:01 +0800
Message-ID: <20261212120401.2070230-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210195757.9654-1-svechnikovstanislav8@gmail.com>
References: <20261210195757.9654-1-svechnikovstanislav8@gmail.com>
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

Hi Stanislav,

On Thu, Dec 10, 2026 at 10:57:57PM +0300, Svechnikov Stanislav wrote:
> Allow the one-cluster overshoot for the $BadClus:$Bad stream only.  All
> other attributes keep the strict volume boundary checks.

Jonathan Pitre reported this in [1], and I sent a fix in [2] that
relaxes the bound for all attributes.  Yours is narrower, so I would
rather see it applied than mine.  A v2 could carry:

Reported-by: Jonathan Pitre <jakeld@gmail.com>
Closes: https://lore.kernel.org/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T7V5Y+FNNHaGUNQ@mail.gmail.com/

Tested on 6ad211033e3e with 64K-cluster images of 4095 whole clusters
and $Bad forged in $MFT and $MFTMirr:

  $Bad covers      before     after
  4095 clusters    mounts     mounts
  4096 clusters    -EINVAL    mounts, write and remount work
  4097 clusters    -EINVAL    -EINVAL

Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

[1] https://lore.kernel.org/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T7V5Y+FNNHaGUNQ@mail.gmail.com/
[2] https://lore.kernel.org/all/20261119070319.3803611-1-zhanxusheng1024@gmail.com/

Thanks,
Zhan Xusheng
