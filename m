Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135749;
	b=4+cwgfQ0hFPrSD9folo27ae64PL8tF59iskXIHMi5YSE28GLhWVTiOLnwP/9UwKOaKDI
	 H51ZjN98JndNcPUs7XNWA2NzbeS3irkgqJgbYROvjuZsF6sSDcuaS6WcSnwbyWQnLopW0
	 w6e6LmuFzq4iaFCH/Dc7r92FH5jeYsjHb2z9CIY8psumZm6zDQVYCE0rYM+9UbJWOCjVd
	 BILWXSkRzQv4/BcIcZiv+5L4Kxe5ydE3+ZfKS0cESpg8esjlxZyGe4E3GwvtczmeBklj9
	 jGdn49drw2qvr+xvARqJA74Sxygxi/xUlvIFwRJopFrevsoP3aufqqmbeCIRdEyEaag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135749;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Hj4CQjF2cso/I+o+k8X4s4M+/s8ZvWY45kA7O+LGN/g=;
	b=CSdlpKse/frYb27NgJmFDWUkAGY8FEMyq7SljVS8ZfZvUfBzR1B29JDUBRMjbddeJToS
	 T2A7fZs1kTm6Q5PZ3U02M8wo3TryzvnnDjCdReJnB5Zt0Ov+lnxXeTK81DzpSve7DP0UE
	 SCEa6r7wKyU612bDYquuR4YmlkyQsJOQempYoIjvAHEwjAjo4LpZ/6irfRe2YOtzo8OdF
	 iHGdE4pE92ZDkaKlp7qaW3/jjt9gJztJo7z42FVP+l6/6E99eAp7O75zXERi97DAjknc7
	 bAd9zdYCLZa6kycMIEjUOMBXP+TNt3suCdZ9fLqnY6yh3HpbhEUnqm4NdXHEM9pk7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=n5DigNXF;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B10606A320
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 14:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B10606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=n5DigNXF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=Hj4CQjF2cso/I+o+k8X4s4M+/s8ZvWY45kA7O+LGN/g=; t=1796135747; x=2111495747; 
	b=n5DigNXFk4emJuYRSP2QQ23decugtoFPostiu5W9li/SYndXrqARuhydb/xdn64X2KTNGIOCJ0A
	NwyEeS2qFEaVhJO9JROuNgPIIS44jlu1JvgvUivkZYa+hNiZ2q9yV1THVv6OV10pBupRoY9C/AfAI
	GbT32zJpMnORyABw11rL2e5f7aBXtxjPC3SkrFqE2zW0j7TTYkDajxfV3Y1MBaAHP0ljlse13zUP1
	OrBFaiRvWZBQk3GfXm1Q0sGOg25P+FMoJdZTg1PL6DThx9Uhsc7wnrKD9eTbvF9kJbpHL7aQRIQH/
	QussH9R90zC5ftPI7TDdGtLq94PfoSfgg8GA==;
Received: from [177.172.123.95] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1xYOxB-00000000gxm-15tC;
	Tue, 01 Dec 2026 15:35:33 +0100
Message-ID: <49f0b3f9-be98-4cf5-807a-2025ef03c199@igalia.com>
Date: Tue, 1 Dec 2026 11:35:41 -0300
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] Documentation: tmpfs: document casefold option
 constraints
To: Tao Cui <cui.tao@linux.dev>
Cc: linux-mm@kvack.org, david@kernel.org, akpm@linux-foundation.org,
 baolin.wang@linux.alibaba.com, krisman@suse.de,
 linux-fsdevel@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>,
 hughd@google.com, Christian Brauner <brauner@kernel.org>
References: <20261123051629.2547645-1-cui.tao@linux.dev>
 <20261123051629.2547645-3-cui.tao@linux.dev>
Content-Language: en-US
From: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
In-Reply-To: <20261123051629.2547645-3-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Em 23/11/2026 02:16, Tao Cui escreveu:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> The casefold and strict_encoding options require CONFIG_UNICODE (both
> are refused without it), strict_encoding must be given together with
> casefold, and availability can be probed via
> /sys/fs/tmpfs/features/casefold.  None of this was documented.
> 
> Also disclose that both options only take effect at initial mount and
> are ignored on remount: shmem_reconfigure() never looks at the parsed
> encoding, so e.g. "remount,casefold=utf8-12.1.0" succeeds without
> changing anything, the same way as the mode, uid and gid options.
> 
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Reviewed-by: André Almeida <andrealmeid@igalia.com>
