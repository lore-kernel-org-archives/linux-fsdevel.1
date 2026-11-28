Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891725;
	b=fbQizso3LCehO72ORGC3oObX/HOLDMIA1Toscfy30hNsUVfhkZvsBRs6n+cu9TI0qg9R
	 vty0xUJgXOaTHZWvlpQCCDg0COHNFK0aGhiXM/h/o8cVknXxVrqSCPO8OIf0HEsYbIfx2
	 mzweMMuBHIkvMp/9wAoRvQWAvBisQGZkT47cYOviR5lEyhGFMYWqWWUkvJrof6I4w+toM
	 iTVLYpwAY/FQUHW5gYpO2EtTzVCxAL0FWMSB0bFK5TLAYf+Jmc9WmVRowXvinAJQBHVIy
	 0Fce7XPc1bGLQ8UATWFvSvUo3iui4UZHxp76NVjFsm1jalJNfnK44hH793VNMcPwSWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tP8QKRJpZigGHJKGRqvFEzv+St6vv1COCqEtNwoaz7I=;
	b=Pc5tzcsWOHLN/LUjaIlEIXmFvBKDb5nlgWKXoSsW5VRbtgFfNUU4URTvPmj9Pb7HS1RN
	 Vljk6kgUhz0U5ili54oLOyhm3SEdhkLpV4qy2SxwzBeD8p47aFJjLfdkffrTw5U/3vCDj
	 3YEk7ZPqQBshHkQu0RF4ln8T/ZQuVHSZQXZM+/ILpWYgP52sHT9PjXsiCn8jshtAtILX3
	 vEfPT7Yx8fQkJZKWRtnvaSY9NFeGEOIVKCEWUFkoRpu/jtkJdGPSkaAtKQP3yAjXpqPVR
	 C2czS0bzy3itb59xYcljIcCNJBquAJAwODefKyJHRsx2xkT4iIy8KibdQVFFzSDgL+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctHZxvZL;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFE1606A321
	for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 18:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BFE1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctHZxvZL
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492f0a1b685so6567168f8f.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 10:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795891723; x=1796496523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tP8QKRJpZigGHJKGRqvFEzv+St6vv1COCqEtNwoaz7I=;
        b=ctHZxvZLGzDBBPiQdLNhiryYkBVagdjrAVP5HEylZjMuqprew8r0Fm5VtE+AXeLFPo
         eDfJcDARK/oAXT08Ris9p1vYcd3uUBDW9jIYzhEzMfaHQGkgyj2nnSVjbuzCyvvt9NjQ
         b3jLJ//T31wkkuY6sqwsEUYtZFi6bQtZZk5YKCzJeixLMZzjL6R6dONHk6R7m89+iEEF
         N/CFTKViUEtddGxRruJNZKuuQIShWY/7iIgh/DsKYs2AehbFIjVp9FLFliptG9DD+j75
         Qg5Lu1z3PRWnf7Spi6EfvF57NL5gxGAElLfdFq4BGwZIQ+xtX62gvzzJcenFhHSddhvM
         LyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795891723; x=1796496523;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tP8QKRJpZigGHJKGRqvFEzv+St6vv1COCqEtNwoaz7I=;
        b=2bEVUfRFHlqFQZm28g5hF1RvhngAurFclisub/O9XU3aKmTXXezibPLz85B3X4ThwZ
         Mynh5oq7PIBUkcVmKB7mzoVtgCv7c9l+z92RPt6ZagoNl2KBfI2WOxJKrS4iYtWUDjnw
         9Z5Uvc6yVL1DPtku0aU4wBoyj5VZCAj2N9CemHPsEp4Qs5UcnSfavBGDL+Rmbj8921yR
         PuboVcJZOTZqQShvsU1WA2Ar9GsJ1ug/sOQWdSpX0+dxocSgjnf7v9v5R7k+OD96zWg/
         Fcvwau0222QDYH2p9Lo0bTlwVM8xYjfz4M6PODJvt7oNy8ETUgrgV0HyLz1O/KqIE60c
         VWPQ==
X-Forwarded-Encrypted: i=1; AL+hErFC8ddxVBOwSEYopvJT+7XePMNDNQ3/EkiQ2E7uQTerWHi6yHVEtSxN76tXIP3+QpcSvmu3n4t4mk33e5q/@vger.kernel.org
X-Gm-Message-State: APuU4Z+PoPYDKIbd4MVdBRyzpxCTuGP/dnvTyivClx4up4Sjq7x3/oCw
	pKCPWapVqFFHq2fRZ7TOb4XaZZHxStQVo2R6aY5RvT8GBvxaBRVVUw4Y
X-Gm-Gg: AZFdTZcHWkK/wsb2BRBjJxiMxTwhXq5IrdRRfCeX2ow6DI4KxCM8gwQb1X5to7FMLXq
	NUKm07FVJHHN60vhplcu2bKXVSR+uzmlnBCQdbuv3MFmYM4v59fZo6iFHSBkvC9KQM0FMfLnDDG
	8aeyUEA7KLk7BQFUVyZBoOampuYyLGFs2OeB6iPpj5+vg2qP53PDBbGn89fLf8rApKaAo5AWFv4
	kW+rJu5nStnVozyEDHj/Wqr9ZAR1Jycc0pa2x1z+qIPI5vQMWzSr9Q6fNCew/gx0Hx9Yta2jUTo
	KnIr66LVQgEwfZ3TBH4lDJRFfvBFcBlSlFtlBmx8Qv2DQgQWoQH/BcRirw6x1Wts1KvNARjwy4r
	5ibR0cCNnvep4xuYM8biEcFMK9wBrMWB7T/ueGWCVyJ4B51WnS3C50VkeZxlX7mxOqz2u2RhDUb
	CLUwKCFzQv0c5XSX7FQGQeRSwIgsXgN5h48zKv2XltM2oBoGbFbJc/wpgtP22pugsCLi0ZfnmCM
	tAIIo84q7fasPmgOy10P36LxPI3T93NfQ6h8RjXm8vMz92qWaeN9gLboDglqH6gRtknMRfTNQ1w
	+6S/y5n7raamhmqEPdKD10anyIh7MlQOzfd2ooDKrRkAQkWy/D53e0LhMQMxwttYpFz6NlMgpKQ
	VCqMIy7NvzeMAvl5HFf7yJleaYvpsFzkwzNmldmIJZGjU4Cg=
X-Received: by 2002:a05:600c:3113:b0:4bb:5f45:c97f with SMTP id 5b1f17b1804b1-4bb88816b2bmr611845555e9.27.1795891723301;
        Sat, 28 Nov 2026 10:48:43 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([105.97.33.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm725115145e9.1.2026.11.28.10.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:48:43 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: brauner@kernel.org
Cc: dhowells@redhat.com,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfs@lists.linux.dev
Subject: Re: cachefiles: cache objects get created on a frozen cache filesystem
Date: Sat, 28 Nov 2026 19:48:40 +0100
Message-ID: <20261128184841.4728-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261114-hingen-unannehmbar-gelage-7397ef6d8e33@brauner>
References: <20261114-hingen-unannehmbar-gelage-7397ef6d8e33@brauner>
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
Content-Transfer-Encoding: 8bit

Hello everyone, I’d like to take this one unless one of you is already working
on it.
Cordially,
