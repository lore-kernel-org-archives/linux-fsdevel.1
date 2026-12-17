Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531095;
	b=m474y0DzRBkMj0y78YS54aTGkCj9C+WHQQXfoK9GQqlOEhEyEOSOAusRidRopvhfJ9Gv
	 8w40A5kctWGTKc+yN91T/PbT+rmX+KaU65o3qHa7V+FzCWRQ4QNEUmjrh6Eg3C0WeX8+s
	 5lHVGySQpB2we2nOQ4cUbgxZfCV/H3PUthTMt09RJ7iJxdf+RwYHKpefJvGla67tdv0kE
	 CwrxE35hgRppMOCffsvADtJNmbFiC4GLrvrtTJp48ZwUJMxG9UchdTsJDZ7LM6klEYRwG
	 YFRzBxWgQMZxBrrih1w4C974WSAAqRx2XV4f2+unxeE7prwf28WERHo6pFfb5Uyh2bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oJvVJavdaR+s/xWJkdndFwcWoGdoG3GO9g+FqH94dIo=;
	b=v2WdxVL6WiK4uj/FZF1nKpqdSRXrG2csIP9uhOZKkbiAOeicdNwF4bTzlVqBLK5rKshA
	 0NkqRaA5AYLGahpcMXwb4g1vw2s08JdI76tFrXXfPRc5k5ubYXBQxl6eKkf/ZpCCiO5QH
	 Ydknc8EIBc4aQ58h675fzVCYSgw19lV/8Pxwz/9psf/r+VefWTgCSNGc6WZOnCQMQ/7eD
	 rXDpMxWYGkhtFaJqQk0K8Tjc6yazToAr4TURAURxz0Cwkj4YwqIUgKbftCqUWZxiQi1DW
	 ojZc7ALe8TpPnbLq1VKX6PRK8QZcidtu9j6eLRTSGRxcTDBBC5l+qZn1/6wEdYUe14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/qyYA0N";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A91606A33D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 18:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A91606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/qyYA0N
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so1519748c88.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 10:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531094; x=1798135894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oJvVJavdaR+s/xWJkdndFwcWoGdoG3GO9g+FqH94dIo=;
        b=m/qyYA0N2MCN/Ur1dUTieb3XDWs/3awgvtNeTZ91+gEtZcPELjB6VLR/k4i110ZSyW
         XefOwaGjpKBIRMr6zB7/RcfbdUliw9BviJESt3C0UhDmcsCk7ZmUkyfbFaY8dbPlxq6/
         iJNkMDVDhsRzoy3drRT7LB/O36jXKfT+0hksnKn9iATp5vnnK/TaXTrHiSezsCVG6e55
         fXFSpTJAeYMT0qGZKCso58A/EmcdW+oQZqrvOMS2g+gPq2erBJvLrC4yzF1XpYHFvBmf
         kdjxi/p6ukZRpn0o/mFL/Co2NNfx9K9gh3JAigpzHoINiXHSw7uF/hLvO6QMGPQ3so+l
         9GYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531094; x=1798135894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oJvVJavdaR+s/xWJkdndFwcWoGdoG3GO9g+FqH94dIo=;
        b=q/17k5i3ugwE09nR/AyLlW0Mq2/loicwyFmRU0CFSKO3dRE3n8uJIUVPTge5Ay62c5
         C3XGBCk0j88fP6QLt9qRd2BmLLnaxfISHwPWFcQkjvUf8DOC/N8ZbILj7tXghAYh1zN3
         rwWW3duFShXjyYjhm1ZvDa18k+HMgISmc5qZb/Ew13ylhu00bsQ2ezQ0oVE7VRYw4vdD
         6n8J90cD3vZ+H1dpnAbW5YBaePSpBbfERdbojIGvtcXnD0q3aRqDzNcoQHLRIPzmxda9
         Uoxr0MSvA0w+xdG7M+mTXHzvC81U25dqveBdoJEHdms5TOD06cD8ptHGSCy2msknJdI7
         mncA==
X-Forwarded-Encrypted: i=1; AL+hErHFEsE+0lPK1NPHXB1u0OMWfofa+WeT98qr97KJwVWB7s4QoRzaay4rnp2GWpvZuuH/dVyEB6uRqaNXsKmG@vger.kernel.org
X-Gm-Message-State: AB4q+uFYf1LepkKmoczs7AeEpHZKNR7T0Jg1EJVL3s4xA1p/EYSo/TyD
	TeCXRwt2Jxx+baORLJmT3j1cnBRkPKWJoLwKuevkTYAXj2ZrCojPXjFA
X-Gm-Gg: AZFdTZcWKArF/cLqT6TdO3feaq5WXV4d7YKLIYUTfU0mYjrTGVGEUND/gZFB6jpCKtO
	Wesk/PXUJjOh9csa+ZUyYBYgbeDTvOGfhmhoWhO61l3uj4QdmtIorX2ky/KXSpy/pt2g65rHNwX
	jsWfFfhuqqaNbuEadXz0w/0ygRM+iLtpuhQzbzFonMS8NbTx8NaPUtai4k7PmiiFVlH7D58pShz
	g7LV1We9ZoW5NSwwGvV192YSl7HA5Su/grDS9+lTd0tpH1PRMdaQ3jF54S6E3f6pkkxkSyBTHOk
	OSndorTtu2Roopr3OHh/si7PZfwjOY1aNZGH5a22GRezE98L70QOPejtRR43MwOQBAqtAT1LlK+
	nxfDrpQ9Of+tXAjqu3bLI3RAkqFrnL55rkFmxT6nkI8Akb9gnOStL0FLLtX9/89m0F1u8Xvx2wY
	JmmQRGeZ8aVW2X1WRbccvmBl7l/im4TWZ089FDP5EoqgX4TwVSXt7quCeUYbLoYkJKZTsQ0lppp
	0NAn8vUtZSRbA7VwpBnciEC5mpnVP6h9PDBMN3DGnZFZ2qNuecoUV/Kr+Mj4L6w/y8fuqaBHM8R
	y53nbXp7+Alw97M6hIbJDk2kLygG4JzEQhwu3iDjJmjDY1oCz0HLt6O2jTfaKlEmb44EgSzOL/S
	b4OJALGsFbiGPkjXrMdCjpAoG23qgNUQL
X-Received: by 2002:a05:701a:ccc5:20b0:1b7:7922:68b8 with SMTP id a92af1059eb24-1bc0a2201ebmr2368824c88.5.1797531094141;
        Thu, 17 Dec 2026 10:11:34 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm19416808c88.13.2026.12.17.10.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:11:33 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu, 17 Dec 2026 10:11:31 -0800
Message-ID: <20261217181132.2249852-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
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

On Wed, 2 Dec 2026 17:06:44 -0800 Andrew Morton wrote:
> I've temporarily turned your patch into a series of three:
>
> 1: add the test
> 2: add your fix
> 3: add a (needed) -fix for the Sashiko thing

I noticed the xas_find_marked() series is no longer in mm-unstable. Is
it on hold, and would you like me to look into the races flagged in the
follow-up review?
