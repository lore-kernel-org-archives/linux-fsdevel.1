Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.89.141.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660611;
	b=Ml+6kRrvn1ycCogDjP8+rrA3uopEGRdtHqQFxxLE317PVvCM6Nne7/bDQMYTUOWi12ag
	 gzA6VfX+c6cDqiIzKZIehiC09UC6QqSE4PS+zO73Npjy/HBzNMskzJF2I7eNaBgzM7KXa
	 /r9Ws6UlsSK25h5mm7atjzqwqF00XbZ/y2K3K3AGlximNZJ8OnaY/JEKR2de9EdMH50YZ
	 KXa/8X3vXFtN9Q2/JHMN1CmEmuExMNw4k2pfmW1S20paVWTDT0141quRKdSsctvA1t5wW
	 5ZaZlnXraJ14NP0MLcyXydS1cPZRyDUCpBewpkcqGgYHOKXDUSltmKy95iHmbZbMFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660611;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:Sender;
	bh=aLYRM+X2tJHzqfDY2j322Dw2Ewacq3VOFaL+3zLA8FI=;
	b=MUkJAWznxXaS7T2XiiazYUiZaI/WxWO7B5O4Yu3CSu8EFc5vqi6z2j9CKuHQeiiOp1y+
	 jv6IdyzzYnacV2tNFOJy8SvTUygHvB+/vayc9asXNJFTqYzXZ5rJrUST07IlZb2zaxlDB
	 LGUJaG60Q3xAaurCNfBoDxwaDZsQZAIj76X5Aoz2jwMKSCK0FjmUTteg77pT0c8OTiJ80
	 +wUYpT9mQzKyLrkGvWxKSg2CnL3guzWaqr3EnSoDM5CTMTqSsQvSw1aA0cVsJvgUADmBG
	 FJGVf6nF9WnaiuMexYzmFfAflJaMOMiIHtJmLCowx5KLHjlRnZtxSLgt+pIJPD5Vf8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zeniv.linux.org.uk;
	spf=none smtp.mailfrom=ftp.linux.org.uk;
	dkim=pass header.d=linux.org.uk header.i=@linux.org.uk header.a=rsa-sha256 header.s=zeniv-20220401 header.b=s4TPD3y1;
	arc=none smtp.remote-ip=62.89.141.173
Received: from zeniv.linux.org.uk (zeniv.linux.org.uk [62.89.141.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36AD606A32D;
	Sat, 19 Dec 2026 06:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zeniv.linux.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=ftp.linux.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linux.org.uk header.i=@linux.org.uk header.a=rsa-sha256 header.s=zeniv-20220401 header.b=s4TPD3y1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=linux.org.uk; s=zeniv-20220401; h=Sender:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=aLYRM+X2tJHzqfDY2j322Dw2Ewacq3VOFaL+3zLA8FI=; b=s4TPD3y1S4CsIKpu85VkcUpMS1
	KtUhsYpomImPAEPaHqOu0/bKT+mlgPOJa8zSEkfCnaJ64ZaCEe9TPjkAGdeiHxIzxxxP02mFC/yKw
	yrx//QPFADL4YRgIM1qJ0vRC57I+/iHgUGci9pXsNHJ4+fhYJl6OPqtbEKZpA3seMTlDsvWAkA/Ws
	gzNbQJ8oMEHbBjtDj2QP1AVmDwlzG6Y8SK5ALaJc7fik/RfoOAgRMkyo1ZOrbN34/wd2lmV2q2u39
	8lZgx/uuglktQmq7smxQfPblARObTYtERfG0KNd+9DH/YVTwRzK7lVYFtRl89i/hijdR5iVmg0mmS
	MA+PaxPg==;
Received: from viro by zeniv.linux.org.uk with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xendt-00000002OKS-1Tuz;
	Sat, 19 Dec 2026 06:10:05 +0000
Date: Sat, 19 Dec 2026 06:10:05 +0000
From: Al Viro <viro@zeniv.linux.org.uk>
To: l1za0.sec@gmail.com
Cc: brauner@kernel.org, jack@suse.cz, rostedt@goodmis.org,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] fs: defer filesystem inode freeing after initialization
 failure
Message-ID: <20261219061005.GC989762@ZenIV>
References: <20261219044318.3905191-1-l1za0.sec@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219044318.3905191-1-l1za0.sec@gmail.com>
Sender: Al Viro <viro@ftp.linux.org.uk>

On Sat, Dec 19, 2026 at 12:43:18PM +0800, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
> 
> A filesystem alloc_inode callback can publish its inode on an RCU
> protected list.

Nice catch - normal use of RCU-delayed freeing is for access from VFS data
structures, but filesystem might, indeed, use it for its private stuff as well.

Said that, I'm not sure that making that thing conditional is worth the
trouble - we are, by definition on a slow path; securite_inode_alloc()
has just failed on us, so avoiding call_rcu() in that case is of dubious
use.   And I'd rather avoid breeding slightly differing variants of the
same logics, especially with ->free_inode checks in the mix.  With unconditional
call_rcu() it becomes identical to the tail of destroy_inode(); I'm not saying
that we should factor those into a common helper, but...
