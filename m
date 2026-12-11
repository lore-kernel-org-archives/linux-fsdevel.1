Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.31.204.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000362;
	b=gJWMdztuIdAPiffuDEzl/BVPySGL7rFS/0S/yDfxRV31YDne73vrcFQxTxjPFeOVw6oj
	 9wMUAl1sQkBRS/HEgPbIRXOyKGx2SwBJOzAENXj6snm3C2p6BmUk1wOjeXjzrRhqATpOu
	 adqe2El5Ii1ZxWKeE6qu9aV4VFItgjERnrrwe6dfDzU4Rk2l8KVzoN/tC3UIwQcO1C1es
	 H/MHOXSZ423Vp4OADA1uI3khIAxXzgB6nvZofDJvHuoEICmOuauB50byxH3so0ochSYLC
	 FShT1CRZuvb6O2igkvyO6QQUzlzL0KCgfdqAR/t8GlDhb+rjYkyvCa/tbfkoAd6vsjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000362;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spamd-Bar:X-Rspamd-Queue-Id:X-Spam-Status;
	bh=PNYr21+w59TGcoAgVV5UfnTjGlZwp6E746v8cGGgMOw=;
	b=5IkLNHgDb9lS5PQj+POZlqB2jnWbpAtjNxM8bUOCOVnPxISFm5IkJtBOr2QWJWQbQSOP
	 Al4zEV+qdg/97sGNqS5LyM5JMEemUIeHjjregHDYM8Oyo7xKs/iNf5gkDFuicIR6hGHfH
	 +KANdA+nf5pgK77Vyf7N3eAZ/fymMtnx8ypB0SFuQ90oziPzvxE/79OEpQ01o4y3h+b+w
	 m0A5HJ92QaLyT88PLrDJm67V5AYk5FsqbHFx99rhei/tu9ryBeY8d8S9ef9FU+mwRch4w
	 ngiamjz777sAhmlL36g9OCcYMEbyVKUAqtLQp/RHLxTFfHiHu2ldcSNGOkxH77r1TZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nic.cz;
	spf=pass smtp.mailfrom=nic.cz;
	dkim=pass header.d=nic.cz header.i=@nic.cz header.a=rsa-sha256 header.s=default header.b=qt9Z9Q0o;
	arc=none smtp.remote-ip=217.31.204.67
Received: from mail.nic.cz (mail.nic.cz [217.31.204.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90FC606A33A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90FC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nic.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nic.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nic.cz header.i=@nic.cz header.a=rsa-sha256 header.s=default header.b=qt9Z9Q0o
Received: from [IPV6:2a02:e98:80:1610:c247:eff:fe4d:d161] (unknown [IPv6:2a02:e98:80:1610:c247:eff:fe4d:d161])
	by mail.nic.cz (Postfix) with ESMTPSA id 96D201C1082;
	Fri, 11 Dec 2026 15:45:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nic.cz; s=default;
	t=1797000349;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PNYr21+w59TGcoAgVV5UfnTjGlZwp6E746v8cGGgMOw=;
	b=qt9Z9Q0omEVGiIGE2zIdBghSPWlegOJhjULWQklWecZ9qqmpaAxd2CIpAxSmXDu7U2IoL7
	f/xfDg4dF4kfjlPCifKK2B6DgMPW3RoGm9CcO1cwbRH+Yatk/dKikCLG0xP9ZQTNMSQmDu
	0wSpHmE+M/pt8XPqdHrQEeBqrlF0EnQ=
Authentication-Results: mail.nic.cz;
	auth=pass smtp.auth=erin.kalouskova@nic.cz smtp.mailfrom=erin.kalouskova@nic.cz
Message-ID: <e990d3ab-1489-40eb-9813-2b52ed5a1a74@nic.cz>
Date: Fri, 11 Dec 2026 15:45:10 +0100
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
Subject: Re: PROBLEM: listmount treats zero file descriptor as sentinel value
To: Christian Brauner <brauner@kernel.org>, viro@zeniv.linux.org.uk,
 jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org
References: <910ce48a-c982-4c6f-91c3-ec723c3c4452@nic.cz>
 <20261210-behandelbar-skifahren-gesegelt-b6f675f6e8c9@brauner>
Content-Language: cs-CZ, en-CA
From: =?UTF-8?Q?Erin_Kalouskov=C3=A1?= <erin.kalouskova@nic.cz>
In-Reply-To: <20261210-behandelbar-skifahren-gesegelt-b6f675f6e8c9@brauner>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-0.10 / 16.00];
	MIME_GOOD(-0.10)[text/plain];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_ZERO(0.00)[0];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:24641, ipnet:2a02:e98::/32, country:CZ];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[nic.cz:s=default];
	FROM_EQ_ENVFROM(0.00)[];
	LOCAL_OUTBOUND(0.00)[];
	RCPT_COUNT_THREE(0.00)[4]
X-Rspamd-Server: mail
X-Rspamd-Action: no action
X-Spamd-Bar: /
X-Rspamd-Queue-Id: 96D201C1082

> Care to send a patch?

Sure thing. Just preëmptive sorry, I am not that much familiar with Linux kernel contributing guidelines, but I will try my best.

Just finished *something* and all I need to finish is testing.

-----

Erin Kalousková<erin.kalouskova@nic.cz>

she/they

System Development Team, Turris, CZ.NIC z.s.p.o.

-----


