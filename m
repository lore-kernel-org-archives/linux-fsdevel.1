Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996378;
	b=3gAb1PtPLqAI8K8m63AfIntHsGkTvURG7FOz/C/BKsGYlvMPi1kJGnpIKqs65+Ya14aW
	 8vB9xpa/zXn10vGWD8seW/CwVSNquJqOaRvyx4t2SxUSZTE20/KmZG3v5/bCGkyD0Kadz
	 UDvcFkBQKezd43udKyxX5/8/V0qfOFMSGZMvCZmC3t+qjptAQq6tm4QfcGU493A15m/ca
	 W8BdhmdYARLt22amxD14+BAxed0JAlTPlUrrRorsA4Acmp5wQuLJ+lkJGkbmj9HgG4Av9
	 6PoI/FcL/US+UZK/cwJb2Jj57evDGgxbMSWjFXJqBQAxzHkACSvLwPVq9H4O8PWVsbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HKWlEFe1qSqF4zp9cN8cbbxyL9PzRfl+ebrHuhqREjs=;
	b=myduozMjz1/VNC7eW354Fn3oMa24X1AY/i0rfeT+uSHka3GSsgQieia22lGDPQSsaB9A
	 aQl8PYm+YpXmK5LKw5JKhuP2HsA2Jm77DoxwCFK79oGVCQKHsLTfDQagEJ9W5uHnL0cap
	 cVf9o7dEhsiXP5CtwAmijXfASXAAD/BorAqPLL/JvoXn3q3yzVysBj2MUPeGDwCaqPheR
	 Kvrc5ZKVGtgcwocSS57Wyh5ON4oLUX9Q4qRW5B9N+yk3WGbvPXWmGT1xxkdGVF0pM7aFl
	 q0UK43UDnnvyW8E6pbgRLdZLSYeZM5uQAn44XA8XG7sr0q+9sz/dvi/8+qV4pCRZh2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOJ73jK3;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AF3606A31C
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 23:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AF3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOJ73jK3
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1ae58d17cd9so11281076c88.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 15:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795996378; x=1796601178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKWlEFe1qSqF4zp9cN8cbbxyL9PzRfl+ebrHuhqREjs=;
        b=lOJ73jK3hRFKTThkjY//RZaSQH7oo35mmGRBxi0ipKdElp3iXFFz3/qCGYnzUUZ4mw
         YtLZkaDyfzGldHCPMaMH8zKgk9gNTmYR5byONrFnSEQ9MAbKYeiaJvkdBIRe5XadMNmL
         anuwhhpD7BOKYhJuAtJKJbTamgnPEC0xPhGZZqIuVlI8XZfy7r6WPxGw3uIUgprms9dn
         UBA0coRmxoEohAnF/pBZKy3o01WTeXj3fAYQBhHilCT6VW2HVzRx6E7BNT+RVfr1hHoW
         y7VP6k72xCczNs6POZUtpBbe5VceY15OOoGqKRVTmf79IEkKAQVN1UYI8oxZqPxec8Iy
         UgBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996378; x=1796601178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKWlEFe1qSqF4zp9cN8cbbxyL9PzRfl+ebrHuhqREjs=;
        b=NoR9/I3HWYOUDJCOvV19VIZBIfHEcT91fHJ2Fsh6AFkV0BNkIsODFes5NjtqFrCv4w
         28cZEFFjh+RB2L4qQpowQdNUFiapbVEyLqWglQOzXLZye5d0zNTxmvQxzwQh/vQwYIja
         w5KXGmOeK8KVxlF3xvj7vqNH0wV0xbX1QuWcVHj6TyjHebmjVBxI25CXFLuXifk1a72o
         IFTVvcqDt4OOptmyP/apUooa00xYheq3ieEF/5T4FObIPjHKWN1V7HXtmlT9ccVqMXSh
         z5in8DPfowO5Aa38ZCnW0po2X32lGt+us6APiPmh+1qzi29SCoe5wxvG1HTbdBBFSNud
         aLAQ==
X-Forwarded-Encrypted: i=1; AL+hErHC06I2qdRUhFmPQUAZ3cKLYWx6YBqcr4BIdsJWzjbHXZ73rzkssHhCIEIGpJmrppx54sIYkbnZMP0ec6ld@vger.kernel.org
X-Gm-Message-State: APuU4Z+NO+gBjD/siF2JApLo3pfg/+rhToDCwZXw6EIlge+9YTxeHsP5
	tX2zo8sCpl949FmcY4cnW/wxsS/Evk9t8P93LzTL+k4F/zqCxkjbWRob
X-Gm-Gg: AZFdTZdOKsqV8wRcA0lPhG7FVlYJQr8UQNA2ldeQThARvN7D8NzSslQU0gemGywaKCp
	7Y7NMqfpCTyN8lbAn6mknno3H9SUxK3WqAkozXg8LBnQWb9NTzPLdnLsbmKDadezyam1EiMTeqa
	IoVsJunyPZGWs6gWS1DG8Sw3MclcCSFcs6j7I3K5FME7ORNGVF4ESvQYZ28sipL06A6FIXEK//6
	AGSQCAr9nRTq9lX4CTeF5A5WyOXCba9HfSssRBWIyu5JFTXwtYVXOY+U7a1Zn7JuTddSSW5QRhz
	0qJK5r98c8dB/o4AV+zjR1SqliDq832InCeG3gibYFSuLqONUWEe+Kkvr856BWcbOlCm1dsS4s1
	sIl4FFX4KItRL1iQ+GkPgnJYZZ+YSNvhtRTtOX6DjgWLJTINmZsg1uno+4gTZrs/PYbhgDnt3sY
	ehUfx90wpKkL1v5xv20/qjOc8Z9XIBtbZ4DMT72e6H3tvr2zfym75r0XnykosTWrsrv8bF4T7LJ
	t2vpBTTer9svqAyqxSdeUW4eXHn/dRiW1K/iZtXR2K55bboklTkVExYczQswh1mYKeKNnMNBfJH
	z/Lm3qctIq/QqqJYCug61fY8veqGPICW+HlEPucDBXNA/0LVtAskwAB54IcWnTuJjYla7rZRvRv
	gfDxvXY6kZXg=
X-Received: by 2002:a05:701b:4513:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5568cf65bmr29867803c88.32.1795996377613;
        Sun, 29 Nov 2026 15:52:57 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm68432403c88.0.2026.11.29.15.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:52:57 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Sun, 29 Nov 2026 15:52:55 -0800
Message-ID: <20261129235255.848478-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org>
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

On Sat, 28 Nov 2026 19:12:03 -0800 Andrew Morton wrote:
> What is the relationship between this and Krystian's identically-named
> patch?

Thanks for taking a look. Krystian's patch is a4e667346a8d. It only
changes xas_find(). This is the same fix for xas_find_marked(), and it
doesn't touch xas_find().

> The kernel was not built.
>
> Well that isn't encouraging :(

Fair point. I've since built an x86_64 defconfig vmlinux
successfully, without errors.
