Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962406;
	b=f6uRHANzlb9I0Em5XHgpqkPOe05LUGsF+d8JuUkzQ8kWgdi66N7jhydJZpZWphqzcGf4
	 vaQ+gWL23YfTdYi9KCf29GvRwm0hjw12sya/YTGut3yqGZV7v3jAWJtdFsY+4r94ph27x
	 2PK2vflpOZz+AMuicB3nhhfmEiwbzJca2oE6kKEW1AKTh3bhiFDm4PVEE0+GnTC8X1LGZ
	 klsZXP+dW8bFfSDitKHYN+S6QfTURgvWKwNA9gPIuoaldWbVRCDvFlppjQmi0oIowJiVA
	 rGsdbNWRgW3FuIPngnVv2Zg3WLv0RCSlxSOjwqINsF7/6u8Fkt7KMbqAlBsbvEFXx9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c3ObIeQY2uvFzl8MTAGX6jmh0nZv/2T8HTyTuJIlY4k=;
	b=aFUQGC4zUo/4AQBJ5tM3GjE9z23w+y1cXEZD0v/m5LmibXyUeTPbJ+yl+Vhps40Xs29d
	 DSKXRWE2y/dIFBUjQJT8xKcc/hnCtyZyF2KBHvMXOZUL6sYuTAPy3xhbbq13wUVCLQFBk
	 KVCzdnajXHRPeTZWBd++chzkLiI/zhkR7sTqJmgIFlPG9jX2dUtk2hDBnc+tpvZBjzxmV
	 AbK0kvl92bSaDpa9vzMcrAtpPWxiqB+Iks99EEdbQvpvK9L6DUOVoLU96oc0E+fHDQK5t
	 5XyEBKdcOFd1JSEs08H6AfFKKs6T6ByF5GIDmEppod6s5j/XWg/RGID+X9sAEwlOkRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3am3ZrD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E28B606A696;
	Tue, 22 Dec 2026 18:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3am3ZrD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36CA41F000E7;
	Tue, 22 Dec 2026 18:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962406;
	bh=c3ObIeQY2uvFzl8MTAGX6jmh0nZv/2T8HTyTuJIlY4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R3am3ZrDxfo2gI2rBHQeWgwlxA0n/FoyrxTs8VZG9P3Q1+GoCapNPRa7dBIkm5tPc
	 l1SKNDsKNS8Ws/hNUe2YqFQFErmHmBauUcOJr1TQizt7OGebIhND0ZPuOBwbjeBc3W
	 0qu1a/3HZXhQNkzqfF6iip5yiedRj1CG2KG3dlMvbTFy3U0NQO1GsWKAIPl5NBZczX
	 cRBwKOtGDLY4whwH/esHV95A9HgkVpxqluShy7Fe/pjbHv7wmK5oRLbDTi28Kw9S8N
	 TgGd5jcAKcY+IutcVGdfrufT6qnr57plXjucO7lDDgu/uWzlEAAsgbzxmJrRyOjUEg
	 CsdUKx9lkJG6Q==
From: Sasha Levin <sashal@kernel.org>
To: Arbab Haider <arbabhaider649@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.12] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 12:59:48 -0500
Message-ID: <2026-12-22-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222100558.87636-1-arbabhaider649@gmail.com>
References: <20261222100558.87636-1-arbabhaider649@gmail.com>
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

On Tue, Dec 22, 2026 at 10:05:56AM +0000, Arbab Haider wrote:
> syzbot reported a divide error in qnx6_mmi_fill_super() when mounting an
> all-zero block device with MS_SILENT and the "mmi_fs" mount option:

Queued for 6.12, thanks. 7.3 and 6.18 got the upstream commit too.

-- 
Thanks,
Sasha
