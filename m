Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980302;
	b=sHUl4zm17qtelkYv+6csyf/7vHAwKozkAccjWKQUzHHTX6kqigjpgmrJIXd3X9SbBnio
	 e2UUmVOkfwJQVnIdk9RfH7kbh7OXQ9FW/h1cxaCsbgEM4k0UZ1aCkYpxqZWEhI7dVqb0x
	 pkmY7K3NRn5R/nuywwrObLETPNdsNovojW3BEIf+HpwxM1qs20iQE7JT1h83V8N3tHaL1
	 kpho0KPf3D8Gt6Zpg2829fs9Doluw3Ot2j7ZZuh7R1oTyi9qXveJrmv+oudZp2qTMQblf
	 1tGdMHglMLLJfC0QaP197xPVFOIxMInoGbw6MxbEVvgBUbm8xZw/cJ4CrFOrp1tGDKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980302;
	h=DMARC-Filter:DKIM-Signature:Content-Type:To:Subject:From:
	 Mime-Version:In-Reply-To:References:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Date:Message-Id:Cc;
	bh=u8B59YgAHmWFycyKPwmswAXi9W2MlClW6xEaQ2uJJ8s=;
	b=MnRIMpxwDFdaXSzcAZ4yfJJvAfaGXhThIDzIbNkiaAZhBAWshr6lfCs7reT9fdrSkjoe
	 SeJBJYo5aptixPTavKCz0+GAlLuHWIY13oatgjknBiTNF8kPJmcw2xVgpIPOXXv5A8IyO
	 uN4jK1oIs2riiwW/HC8xTVg9cEJSrcV8EYjQfnnF2bk+SqNhWndSJ3x1SQsNY8ZnFpsdk
	 TdA6OGdWw5isKXYwhYMONj0uuRGZvFMYndus7Vr9yDAGLwe4xK8wOMiYy2EQ5xyMlxvcx
	 RXzc+LnKq/83X+bPjE/1G4pZJ0xB4U/kKR5CTihuJLfuL3hp3SkkVEO00hOEFAVnn/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=By1jWEjl;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622CE606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 09:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=By1jWEjl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796980294; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=u8B59YgAHmWFycyKPwmswAXi9W2MlClW6xEaQ2uJJ8s=;
 b=By1jWEjl80lV9rpJnrmSAtWroYz27pKkxisOiF3HWqQoVJr6OmX0ts2n23ebS0g8Pu5Pap
 tnfmP7WIAsYDJJTrOGxk4pxiujNMLmSTcjEEojt+8sITbXw4rAPvjJhXTEXoxRGxSDT/FQ
 YnCqUnzFXpr2cyF0BW2y81ZgxKsyNc2mIKvVu6OHIfZd0t9VAg/8eRN5Vvk8OSbgn6ZFUH
 sdujZpoJj98Un1SEa1rAAuZNBiIgEH6iEG85OvolTV2GeUs/LSn1urz7en0RC4S1muTxEW
 +2Wt8vFGUBHX3N60RcQWs5AacBi06KjVhI00fhv0x3GuRMAWZ0Y3AvZodwtvcw==
Content-Type: text/plain; charset=UTF-8
To: "Christoph Hellwig" <hch@lst.de>
Subject: Re: [PATCH 2/2] iomap: don't use struct iomap_iter for simple dio reads
From: "changfengnan" <changfengnan@bytedance.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261211075044.4000714-3-hch@lst.de>
References: <20261211075044.4000714-1-hch@lst.de>
	<20261211075044.4000714-3-hch@lst.de>
X-Lms-Return-Path: <lba+16b1bbe44+48d3a8+vger.kernel.org+changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
Date: Fri, 11 Dec 2026 17:11:29 +0800
Message-Id: <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.1ff6314f.1e90.48bf.8000.0689401fd0b1@bytedance.com>
Cc: "Christian Brauner" <brauner@kernel.org>, 
	"Theodore Ts'o" <tytso@mit.edu>, "Carlos Maiolino" <cem@kernel.org>, 
	"Jan Kara" <jack@suse.cz>, <linux-ext4@vger.kernel.org>, 
	<linux-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>, 
	"Carlos Maiolino" <cmaiolino@redhat.com>

Looks good.
Reviewed-by: Fengnan Chang <changfengnan@bytedance.com>
