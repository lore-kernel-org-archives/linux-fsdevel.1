Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.31.204.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020988;
	b=f7LKU7aoynjEzAgfUmSqbl13fWlQxRLK3C1Kj38el97tH+VbEhPujMMPcQObFfPmLtke
	 N1rvSncC2kfjR71lyuU3JrP5kb+Q6qBaVT1mAxnh8CVu980Wrc/87lUw0P8j60Rt56M7t
	 +GEEodAqXDtLJe3GtMdegPKoHamXse0b2OYwoi8bNSCn5bdzIyYOXJ3eoaqenickP6ts2
	 qtVx/NO0Mf/oV2FQLzn+Rme/yaHG1j1xxnqPMPpG4yJ3QQHJlp2tC5Ca0WL6OSOUWsBf/
	 FhjzrHISbonVIL8nnFdK/V6NQcyHYLdDGqu40rmryVw77j3YUpcbqXowRG4LPsvXF7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020988;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spamd-Bar:X-Rspamd-Queue-Id:X-Spam-Status;
	bh=/n1MR9IuonLOzFiG7qiC0j1Ml+J3+fMPyFOZdSGxcJA=;
	b=vXAG/asoA1jTHMZrpc2Xs8v0cuHbBl9Xs4dS6O2ffEe5UWMbAUcDGJ38O28Fziivdma2
	 0uBVb8UVbPHNtBqdBjEgyiKL/iWfjUMyukX6iDbbscsn0VdLMgMef/pA/JAKSkkBZAXaT
	 cS6rGobe1LgeE5mraC6Hy4WcscELG41vrrt2CfFqoKZ7EWr5wuM5OvdqukoocpTAnw6fa
	 2h6uZ6+t78QP0rIfCGI4iqN9BCN8OWUNgetbQL4zus3sRhTdRxzunZJ0wJykNYhmTZFkN
	 tyuutq74NoTdH2RfnfuipUz74LgqlknRkcGa3ipMlCQrlndFz4WwgDWJmKaEDJ1meDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nic.cz;
	spf=pass smtp.mailfrom=nic.cz;
	dkim=pass header.d=nic.cz header.i=@nic.cz header.a=rsa-sha256 header.s=default header.b=FAMfA9+9;
	arc=none smtp.remote-ip=217.31.204.67
Received: from mail.nic.cz (mail.nic.cz [217.31.204.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E302606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 20:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E302606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nic.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nic.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nic.cz header.i=@nic.cz header.a=rsa-sha256 header.s=default header.b=FAMfA9+9
Received: from yumeko (unknown [IPv6:2a02:e98:80:1610:aef2:3cff:fea2:5ecb])
	by mail.nic.cz (Postfix) with ESMTPSA id C93401C1140;
	Fri, 11 Dec 2026 21:29:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nic.cz; s=default;
	t=1797020985;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/n1MR9IuonLOzFiG7qiC0j1Ml+J3+fMPyFOZdSGxcJA=;
	b=FAMfA9+95u6EgYu6Mg3gVRKjwxG8574QcmytJo2igsQLVVplmh0+Frn3GUr6Y0FIv04g5k
	k/cz+QTYYbM0Y2lUDeCu5ZpC+gKWp8CM+GnBrq9UoshNgnwIP3O5N+4xO2iHLz54lpX8uz
	ZoF0teQ9mHIQ62MejJKf8bJVIzmRbCY=
Authentication-Results: mail.nic.cz;
	auth=pass smtp.auth=erin.kalouskova@nic.cz smtp.mailfrom=erin.kalouskova@nic.cz
From: =?UTF-8?q?Erin=20Kalouskov=C3=A1?= <erin.kalouskova@nic.cz>
To: Christian Brauner <brauner@kernel.org>,
	viro@zeniv.linux.org.uk,
	jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org
Subject: [PATCH] fs: introduce explicit STATMOUNT_BY_NS_FD flag
Date: Fri, 11 Dec 2026 21:28:59 +0100
Message-ID: <20261211202902.344975-1-erin.kalouskova@nic.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-behandelbar-skifahren-gesegelt-b6f675f6e8c9@brauner>
References: <20261210-behandelbar-skifahren-gesegelt-b6f675f6e8c9@brauner>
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
X-Spamd-Result: default: False [1.97 / 16.00];
	MID_CONTAINS_FROM(1.00)[];
	R_MIXED_CHARSET(0.56)[subject];
	R_MISSING_CHARSET(0.50)[];
	MIME_GOOD(-0.10)[text/plain];
	BAYES_SPAM(0.01)[49.26%];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:24641, ipnet:2a02:e98::/32, country:CZ];
	LOCAL_OUTBOUND(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	RCVD_COUNT_ZERO(0.00)[0];
	DKIM_SIGNED(0.00)[nic.cz:s=default];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: mail
X-Rspamd-Action: no action
X-Spamd-Bar: +
X-Rspamd-Queue-Id: C93401C1140

Here I made patch (hopefully) implementing this. I am not experienced with Linux kernel deveolpment,
this is my first patch I send somewhere, sorry if I didn't get some conventions right.

