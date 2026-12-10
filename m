Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930930;
	b=jhudB5fpd6F67jbdyYS0O7sV+pBGLOZmkRuSMcZ0kfg4M3DH9pxfsLj0SuJmF2Diy1+N
	 IuiFQxUTLg5Bl6UTYP5HfWDxroU/5e6Up3txk4tE7y8Ey5mRgKYyrHuV0naSQGU7LdPnn
	 Q4KLUJ13XD4mGL6rVNApUXRqnzqeodwO4MM2DxvtqkwVmyYL4GNHZ7yIxN0HjiB/Ol6nK
	 hl3O7Adn2bS9hi5zjXvCdg6aR9fV8rhQLjvOqT2VnCAMsLXAgejonEp1yb8MPkZR6yzjz
	 TI7sWm6eydCQEzQ3jgT6wAFgo9TkQimi7sAuqJbfOcXIATXEpqjDkdJaGKl7c8ks8cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=ppZNsdpMuRN2709KOD8mwZV/HWBfH3dgEnRQmt/BjQnG9x4ohp5w/wzl+Fol6TWvKIk4
	 uGzFXiUHtNzWXWkJ2W7JyiwmO0qrZoTASoT47AiERvt3j6LpgM3lX2Vpx5vTyadtpZ7ll
	 WA3+a5Y/MnKKRKv9JuyoUG9ASNQcVV24tGbe3M58Js+1NfwRlmcYa3JudZVjd6i8a0wx6
	 bv1+RpyhWeg6nUbiV8SHMbporGQdbzW6X6DT/qH3XJS812BznxdSo9fZXw+53YltvFNH6
	 5VJ6xsweqJCLrIFaP6J1R1nx1oSYWjMVHJu1z2vPHwneH/3oSZZmBdls5fMloFroP7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907B060A2627
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907B060A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4d02cee5554so4204fac.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=1QVaEfi2FpBNzH2yQlqRlJwG+PCbQoKMl6/o8YuaS8+eWDLHrQgCt8ocind3vF2z29
         Bny63IxAQnRyJlIirGOp4V8fZWnRo9miLYuTNF9ZhDmtG1nXXbtdqqOjMgry3vFN+4n3
         foQ4Ki8LQWbiqhZcvc+MDqupl+Nk3/V1HqiZLO5qedvmHR+kiCFctbb7Fg7U2Dn2ImGm
         L0D7jo72k4AtsnYfOFqEX9909Z7JEYxe7IzlKcrJ8FFKzl/u9z3/ecrc47R9AWuQiHcg
         jE6SazuWliaX8RNDTHA5XL8qKHe8EGAKZL2lnk/hAopoAN68Dl/DjP+/PikcmOmMZucj
         PKFw==
X-Forwarded-Encrypted: i=1; AL+hErFOa4xtk+mevRPAcGiYQ/BaImG+sQDgccvYgKZlOt7Sm+vw3WulZZAvdm/gFUCJI/9ObV3Mgl1hS8DLpRod@vger.kernel.org
X-Gm-Message-State: APuU4Z/zYjMfrBxIF+cNKRlci95FMiIAkdHlF5kicR2TvRIeDGTYPbg3
	WTTv/ujdhx2W/U4fHqGs7usNmAdNmfh0CeNx+mYF/P0ZKMplNWuvq3oz
X-Gm-Gg: AZFdTZeN9xWwyMB548jC7DWRJxFf93PJHaVy0RSWCgxH18PE4f7QbbquK+ckVVzitaG
	n9bmTeoUkSrXBklQE+REvHhv6FrKmLe7jEDfK+PhxpCBE8rn7IAePV1gfcj3POiWf3qSLZMmoA7
	4IiWy6ygaDxaOFjgNKGOfQs4JcUHk7IQXJ6W4oOUEXvYF1L913Y51kV2Gj8B9sn6Q9JBVZHlXQQ
	DUcsrV8ki9VNfzdZCrKG2b4Q6npQTBcoL9q6yTtv6Zo/3cYh0aPIVHsKGS74Koskbo4Ofm4Hclh
	WUShWy9x/49sxPFBseeNxhWRqggTs4Ak/MGdTxTkD0v4Gxsry/ouuTX9vOp0BAeScgKJvld8tC1
	W3pyJ9x8ATtI+xk+c5nFf5qfsu4Vs6lBjLauBheL9p5NSJdSxE8c7M5wXhPK+ZSrfRuXZfQrVDs
	oSw+4bb8Se/NVVu/B6ovIPdOA22yGUsjsc6ftzyswHaa8uWdTxKBAIqtZmX6EdATDiAi9NYG56i
	+l4nM37YUBDX5u4KN7q2sC9vs20zmmcxAnP01pTNpbQGR2F964lt/8SovpbtgYf0G4IsAJcT9k/
	vflwX0g2w6QBp93n6yST0arTvcwFunPZBwW07hF7Be50RwzTb1wIT+xecFNgrd9UbZHHSZb+71w
	B+7DmbJ/FuJM0yJjHNmVt8UKEvppr2yVCr2gZ/5JsL2gw8J2vq/KjR58/P4nW9O6w3t2ay2KlBo
	887Vf4I8+Qdbj6vpwyJIECAtcpeXyZiCxXOpyVl3wdfvz+SqJ7PIPQ7cUW5YyQ+6V92T4VeSYEV
	LHYIw==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

