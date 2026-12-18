Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555592;
	b=TQh9WL/zOvjYInyTUeMwxh0nccff7yx8tvcDeLgGfVCM4GfyBVZFjFZuA9aBMVUZaypd
	 jh6ELn8/n+ot1uzQPAb/bByEp4MrKOnH6cv25Hvp66WYqiiHaRg+ospTOmtbMjqLN8tJ1
	 N8NAjiOw6vzjDACKtNHMiqICxQl+bTeF7ofHKHbiikmCtIDjbeNlGuwoxaD5HBJcOaL6C
	 3cHAGNtduJiSwHXXNtz4CefeRVQc4t1kuZaF0z7z07U3t6abY5/LFFeLBlescNib8U7f+
	 62BDXfiOv9WYQ8JiZ+B4AIT2a3HBbzY4vEzdYEqWL5xwS6czMyJiIHDxiWCp4PVJSag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WmDy2TAmaUUTM+kWh/oCCG1tBuWGWOiwCSnsqWK15u4=;
	b=Fv6rqsP5Oddr7mZIfonuUEEchZdOQdgZNhPPMY8PgqhywURHHRB6J2uUQvILPC0BNavZ
	 cA9/BK83DBbmhXxeaf/mQZjDj2AF2KioIqiozmQJXVJI3T8mjVHq/pB3RvpVuD+Z8hm+t
	 IF1Y1eM5KrIPj8BfLnVMKupOtimW6gV+IqJg8oxl9RSZe0SurHVK4pgTQ6D2ZlWxX89Jf
	 UUWUJL5LW/p6RdomLXCXndeWGccW23hxetHWQt/IuPzZVRXQ8ZlIOMzrVmu47oKnxlFwk
	 TLkOCeAQRdjbs6XbjXeugkAXYF6aOBG4hzXiw++0134KJNxRF6dwQhg8NwdlRzfXK5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5Kh43zy;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89074606A329
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 00:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89074606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5Kh43zy
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1847364c88.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 16:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555591; x=1798160391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmDy2TAmaUUTM+kWh/oCCG1tBuWGWOiwCSnsqWK15u4=;
        b=D5Kh43zyRleIPTEvL8nEAJ7EevjhvENj3AZaZ7zbcKiQPyfmQ9qlv2yM2aMVPjimIN
         pF9w+TwrD/e6tgWPq5TveNxr2iRISXxnLhFwB+4c3VOCWS+tJxIPqb28AmVMYI8GcXUv
         olJ09aeAw3CFKezdrBuLJESt6J61E6wY+dTo+6/OT9np9YnZt+792pY/JWZ1WPrjNl/E
         kzork5mdd4mSljh/+ynd8S0HA7wVqhWZ8P1IFDt/cNaepl2iIC7/PBUf8Sk751vLfvC6
         sXsZ7FqwtrAWj2Fd7YMkVwfg4EmFIAytLCDNDJL+24POzVzeZ9zNIL7/PT0J4pY5jpFa
         dKiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555591; x=1798160391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WmDy2TAmaUUTM+kWh/oCCG1tBuWGWOiwCSnsqWK15u4=;
        b=yqg37yVlOG6l/XqWhuplICb5dxlKFGnn+9PI4hCX1D1DWbl3NTYKswRwteJr75A/Bu
         xf8UNwSSAGKJPJ18SiB2O6xXgr7K8pCJ772r3bcx4Q5AGMldRXdAWk0QXIS/UL0NvbyM
         IybtpN2vqFfNPu023OJjePg2NSLFSS/dcZ9L6NbJBV7/ZWvXIZ69omblYBZWOo9sYRL7
         RSmndV5mMR0DGzORLmM0nm2CTPkjootaOWqm9/rL/HZB2ANY1T660Wp3ksUvcxt7lt1P
         DOSGFv0viONBLb3X/a+RR2sHI2UAcmtJgJb0FjpOoUHfpLC8lrHI6BuuraP8EVj6Nl23
         qBeA==
X-Forwarded-Encrypted: i=1; AL+hErGcwoKen2RlvRlRbnE89M1WMR7/apy9XmFr8AlW1UgLdF1BajQrEBKSFmoGUJ5CnQKMtWPvNjauFiZ99+yq@vger.kernel.org
X-Gm-Message-State: AB4q+uGI5fGJmaxl9b7r99lwJyKcwA7IpGCGdObGYGjBj/tnZgmwycp8
	m8Oo6+Ob5BdQmE8pls7o2JJAe00ogaXbO6ov3tTCQGCfqagJgMfM82yI3C54p3aR
X-Gm-Gg: AZFdTZfo+VJiaGlJ2X8iXNtBqI4G7QoS/MbsCHjM5OpMMLZlpdTQS1R2ppxKVHSHBqq
	en9kB4cw/kJhNluzAbeldJd+CJklteGlc3zFBEj13k2FxovaOydzI9J9BT8BxOP/hB1znlC1ing
	WdooBjaxlgkz4X49iK+qniiM+qQy3qWHr+NmIao1IzXQKGn40j7oFT2BuuKgaMDpOcX17mCNeNx
	y3wZ3W+tGm6ZQzmlYNIUt752SuCEck1OE8zpuGDVaTvL2jHxwhW6JCcg2SZAiyJ97yRCfZgHkTG
	f+2VLZSv7/kMPpyosfef/Ip/M5aQnt4ffTtKXrPQAgIHdWA0a8EunnDQ5m4DtmIVpHA70L1lqmA
	nDpc+tC5Kh2JSlnc5ShytMyIVSg07lrX0L7r1dRDJ68izED1ytpaYU7PSDM2blhMKCGAI0V0geu
	XK7FWca3FgpFJqTA2IMEwrozdEe9BjM+koeCjku4QyqE4lKOpEq53vDxxtK1WMbKgBDMTHE6+aA
	RqCMIPXBiqdy6PoVJgPRmwbGK1fd226pRJRwDEliPGcQzBLTmddrUksGhKjWlxWmzYDRpGK/eYT
	lP8LjbTr8FcN2gJ+cFA001zhBjTZ9SuydjFMK45eBmsWF98hIZDjh8go6Na6oUirEB31BU5bRYK
	D8Jv7uZVTJgloF4jD6XYX/kM73rdANEpJ
X-Received: by 2002:a05:7022:ead3:b0:1bc:def4:fde0 with SMTP id a92af1059eb24-1be98e6665cmr447392c88.24.1797555591396;
        Thu, 17 Dec 2026 16:59:51 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1be1836f8a2sm2382396c88.2.2026.12.17.16.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:59:50 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu, 17 Dec 2026 16:59:49 -0800
Message-ID: <20261218005949.2553917-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217164936.674822be2fc3d63fff4d1979@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org> <20261217181132.2249852-1-heyheyco@gmail.com> <20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org> <20261218002134.2529324-1-heyheyco@gmail.com> <20261217164936.674822be2fc3d63fff4d1979@linux-foundation.org>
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

On Thu, 17 Dec 2026 16:49:36 -0800 Andrew Morton wrote:
> Sounds great, thanks!  Please prepare that as a 2-patch series - I like
> to see the selftest separated out.
>
> There's no hurry on this - mm development has fallen asleep so any time
> in January would suit :)

Sounds good, I'll send the 2-patch v4 in January. Happy holidays!
