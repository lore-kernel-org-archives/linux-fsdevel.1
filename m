Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600502;
	b=jYrs5I+h/XnJxuHY6CKzp6ZJZYvi1dHtxJyDc6bWqUG9j5xoON0dkubCJRmC5pFhtKgW
	 jV1BgJC9t1dc1jS79Q52HAZWTPy+gcVPUkD13kubSXl9hoVWA3yTduFI9dL9WU+yg9ZGx
	 Da4XmGkxKZ+jT5L21s6anqMXRmqGOUWPQDEQwJEtZq5t97lPhznGym8FrDWdU9Mx5rtj7
	 8JObsF5IoMf7UuGX0kfs5okXGrSupK96J2NFsz0LGovO5QmjuCRJKExhY/p0kv+yIzuIu
	 /SIHouNQ/Km6ItfHsIZF1QUxtVOUYe11q5FBtchv4Dtgql+BGPgtvbWcwlKz6tVZghA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=2NZcJfu3i3w2gUqB63BbkYalSkshsZwIgp8bTzIuKYw=;
	b=nteoUPHbLDJsWLJ4tF7DcHPaE/TWDP0Ht2yrqWsdG1/op8ne4FnHbD3HVv+n6fZGgo8m
	 wE4j+uFKw7aYj+D2FZ3tiFI+iBnM3IGUhtz3PBTmA77stTYyIWZslGBauTgeDLmYC3FRn
	 hOdUnG+NvdLCIfbO3+oDp6dHp4OzW6PIumD7NgYnEw0xhFo4knfU3XQ0RzkCsPBz32QJz
	 vi2ftwaAZTcbdFV8vQC2zHwKp78lXLKTmIfSf86zC8e0A3GQjT1BSBMXqi2egcu7fa4kt
	 awk+OL3M8T1Drbc1XVqbjWzCgoQ5y8W+z5T7XXiAMArPPcLyhMEMhlCavY5frovqwrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QlsDA/Rh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80088606A31F;
	Sun,  6 Dec 2026 23:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlsDA/Rh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531B81F0093B;
	Sun,  6 Dec 2026 23:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796600502;
	bh=2NZcJfu3i3w2gUqB63BbkYalSkshsZwIgp8bTzIuKYw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=QlsDA/RhqXkV3fCg5uXJ7CBWbQLM3WbMG1VzJACwP/DLMQVrvYQLBJ5OsGinXZLR6
	 imLkaXNOeTG9ghWyAh8zsxoEOCHiJljKYcsBAoiw4Re+ygY2um97uDz4wE+3cu4Nsz
	 4ep01Mjpj1xgSUBgGf1TbJFl1EdcA9WB8TIcytB9Pw/eKp4DP0z0F+M5sLrxEvNrDh
	 /lP/+G2yuBn00WCCJl5FO+JLMJCTpXchqeMheMY0YbIMW7iqldgCB7FynJppT29AH0
	 JghDZYRpLV+DC1cifF3okROu6DyykyPtvn7jTNiyc8Se7sgn9P2s4K7c/2sslx1e+J
	 E/NaG4KcmmL+w==
From: Thomas Gleixner <tglx@kernel.org>
To: Edward Adam Davis <eadavis@sina.com>,
 syzbot+667788430769ef9ddf25@syzkaller.appspotmail.com
Cc: anna-maria@linutronix.de, frederic@kernel.org, richardcochran@gmail.com,
 driver-core@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, dakr@kernel.org,
 syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] ptp: posix clock is available after it has been
 successfully registered
In-Reply-To: <20261116034957.40991-1-eadavis@sina.com>
References: <6af9e1eb.920b2b3a.148c65.002f.GAE@google.com>
 <20261116034957.40991-1-eadavis@sina.com>
Date: Mon, 07 Dec 2026 00:41:38 +0100
Message-ID: <875wx6kmdp.ffs@fw13>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, Nov 16 2026 at 11:49, Edward Adam Davis wrote:

   https://patch.msgid.link/20261116032853.825-1-26031212468@stu.xidian.edu.cn

should fix that problem, no?

Thanks,

        tglx
