Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150034;
	b=vG3nkHqtsLJ0LGbkJ3jvM35eeZBU+9RXSgDonW0jp3ZBg18abIHf2+hoCU86bjERpcyX
	 qf2m+lF0YD7A4PHT0CNgGUjTL6PsVFjoUoun6Xs+Q0Xarn+DOfavGbcxXZ+/dKHnQQp+8
	 Byz9eB2kZGXWHk/G7s8w/FYbnU04WGrHQ0SPLwxCQlnuwu11y0H9fUJpFPAHzHWhLfvF3
	 wBpz1zbcbyZz8Zvo+iLKoaaCjVrMX7bF+R+gvhGePumxzEQHrTth6iWnHdLucsvPsHzDN
	 xINc26cyX9b7RV0df6p91Eb6zwL4NKLK1ezQ08sJY91bL5GPtyLnHY5QrbuaVHzFduQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GhRr6BzIAyJb71K6SyiG0ArvC1wIOgZOznYdZe9duLc=;
	b=xHOs1uA/Fu+7t+K+t2S4t+Cn6wZy7FdFeGtnty6aocQA0hBrdCm4/zykSzdb2NAI7jMG
	 p9GEtMiaH0hHxbqTNufpk+fgQfF1f2UZDZjQNrNAVwgI7UNSyGkR97jPOwbj0W4HDgKfY
	 eS9ArNwcPp4eMjQTT+BQrDGpgnZ9B2OlsVwu/CVHHbW8H8uIp7yrFHtboWXM32SnCtWg8
	 1vrEiWrFCEesqDdXIM4IsSDoGh/CsZscp7GgGkSpVw3ZtnjjQSz0fMsIO6lXLW2plPRp+
	 yrq6vn+fjp0X8oU2fpo/NNmwYNnJfRKw7Cq7yisRiHeKmKZR5i4zP6i1Xw9455dbfHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=IhG0ZQhw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCC1606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 18:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=IhG0ZQhw
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so16913456eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 10:33:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150033; cv=none;
        d=google.com; s=arc-20260327;
        b=hCsIrWnwCE9qnPvNJFpIn+qjB0xw5Nha7qj6CTbze9V8mk7uzK4drEyuiqIWxSvnDE
         FtP331GCJe8WIk6EzMNetn2Ei6Kiv8qU4Fo8ZzG9rTvctmzwfEuldrqZSzXPduNh5gJG
         47LMKFtjacQ1xdow7yLj2KnS3EF+6zr/QtrjE14vHjg2i+MJAST7Md1Ht6e9D9RzCg6t
         7EBL48mYoLrD5s50EvFpkvs0iu9czGbV/YvCBdLFMbmSQNy3zD+y9XLzqoONbjDQ/lrb
         Dimxh5T3Ds/9x1WrlFHy/q3CBZ0DDYjkjpKh09rCgOzAnzOvLWKa422lw/8wngfEZrEc
         rNfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GhRr6BzIAyJb71K6SyiG0ArvC1wIOgZOznYdZe9duLc=;
        fh=ZttahcPC88W0DS2AgK/5pqrTLzeLC4EicE/EV3EYpgs=;
        b=j4ZBaj0nhUq+ek5OOFLsOa6qbWE9VHVKQciA7oxsSBz/BM5dhzWiz2h3w8EEQQZ/Te
         /MS+vIYqzKCaF8JsXRaH+Xhlc2ASzDDEH/5GU3bzD/yZ+GZRWVXwc/llmefwaXpIaVx/
         PF11doEnNnBrRn/tnNBVtvwfA1s4xbDhmrm7CqZtIvbAYfdfJUDl6r1FwLLTCtRofXtP
         D/il6vHvgYRMl4h1YsZZIetzKPnUzRv+KTMyJRzWf5ZbjeUs//T9hK2G1cZpoTntXF+D
         kzMCbsf0wUSXy3YAqSJrwur/W0Oht7gB5oQ5pRejjoctrbnW3IZemeidIRV6Owy4vw3I
         FqWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796150033; x=1796754833; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GhRr6BzIAyJb71K6SyiG0ArvC1wIOgZOznYdZe9duLc=;
        b=IhG0ZQhwGBCph0aVjWEez0AwHRLI1+EhFEsqDtWUKIZ2n5BQG8tI9+qpOmW4jqpNbF
         1wovGHoH2Yzu6tEuQ85Gl9Zj+hKliw26zC5x9r71QWxwKtnfZnUKrSCQ2o5j7o/5IyPJ
         C0RXvzr63IHbuXPnDwG5s01afUwTI5lC3cH3QRUU0WXFY8z/IUL4GN8M1iFmkx/Z2+K2
         WOPCUL+70/8LuDUmh6SqLBr11AE5iUiUxEPS8jJER2dRyQM5IQFWcIs6tA7ZrPEggfEG
         8CWmjSHW0ihdNmV16ra2uYsANpRXZ8OqzQMZqANHk6aZ54DuWaYmY0CaP8l6bUSbUVeS
         7BOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150033; x=1796754833;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GhRr6BzIAyJb71K6SyiG0ArvC1wIOgZOznYdZe9duLc=;
        b=URZheyL9wHKHwGW/X9JgnteCbHmfPdAxs4Zs79V3BhsaIQ5HUGqO/JyriE8oSffF99
         NiWC/CpsSWs28amnpfAFC587xlp7NIzC41YHPNJzkBw2ecYEHJn4btayPi/mu0MPkqLN
         TcSaOiR5ppcuI7cHeFZrr+aW2XhbgBpTxp7NpOWVDPP24oAP5s8LMjm/hthDNlAJTk+a
         svvCbIkvvpAQMhfKTq7tjrUaB7dUM1oVlqoAp6y9IM34QjOlDe5Ov7kTdq6YTpA86Vc3
         G32qTpDbQKbOer3zzTLD3LrEmU65O9sMuXxErvt8+LiiSHzF5/+exWmRLy6VDjA25+AU
         r+6w==
X-Forwarded-Encrypted: i=1; AL+hErHgmCy5PCX0Buu9I7QzzGkh0luzSeBWMzyZnzlGlFNGF+opG+yhpDG4lDU9+FlZYFic1OF6+78UVlc0zaYq@vger.kernel.org
X-Gm-Message-State: APuU4Z80y7xxd31C/rxPIhiOXN0E5eB9bxhEMqDA5NuAfR5376cPszZl
	DU8daVRfX/T6+gwyTyVLGBfUDnM5B5nEgkw5BCAuDLevtz388MtEileloyYKUPjSwbR0mDZ+ann
	pFT/iJTXVF3vrGIM+YgyHCpTrgnKEzyaEjZBbKPeJIw==
X-Gm-Gg: AZFdTZdfKud66YWZ01QkWoFUYKEuU+zwwUKCfRp25g4vHMB3Fqn0T2QE8Br1gcgUFYw
	MY9KYbkywG8mPPeWVpf8sa5xhOiK5HB60mceQFt+w+mMRe8FKSe10/rE+7jLseiU0IyATAg9zH1
	0h64mDl81ieS3xxB5FO5mUpgxZ1HkFX1fY64zWFe7+7tYNzKMwSKHz5bqs3y/31QyoM7/hgFr1a
	1nurYoJU7aUnUuQab3ii3U/59BYZQCOnV3JsRE+DgsIuO4TsqjSesfBkM4utg9SOKb6GCbn6pSt
	QBtKgR32slA7nl8cXFOfuEY9/c3YBRSGJie0+vhrdjRYcchvuzZ7SdV+oQ7NaoVUIUugQdIywqF
	1S3f2GX7PmKOSDuxQeHD/zVSXQg7eJZ1tY8TEGQk=
X-Received: by 2002:a05:7301:4b10:b0:386:ab5a:d3f6 with SMTP id
 5a478bee46e88-386ab5ad528mr27902916eec.19.1796150032910; Tue, 01 Dec 2026
 10:33:52 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201174324.5991-1-amit@modal.com>
In-Reply-To: <20261201174324.5991-1-amit@modal.com>
From: Amit Prasad <amit@modal.com>
Date: Tue, 1 Dec 2026 13:33:41 -0500
X-Gm-Features: Aa3M54rrwVnjmVIGlZQi8UMkwpDKFWyEVIl7NNMuMeQTBFVFoeQddbPOtE-oqi4
Message-ID: <CAOZ=hg7_LpHqtZ5tE=VNKxtYAYHba2TKaxy=ZibK=75A1B2+4Q@mail.gmail.com>
Subject: Re: [PATCH 0/2] fsdax: handle short dax_direct_access() ranges
To: apopple@nvidia.com, brauner@kernel.org, viro@zeniv.linux.org.uk
Cc: jack@suse.cz, willy@infradead.org, djwong@kernel.org, 
	alison.schofield@intel.com, nvdimm@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Adding Alistair Popple, I missed this notice, sorry about that:
https://lore.kernel.org/nvdimm/20261110210152.3494345-1-dave.jiang@intel.com/

Full series at:
https://lore.kernel.org/nvdimm/20261201174324.5991-1-amit@modal.com/

Amit
