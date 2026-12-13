Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122952;
	b=achjAW8EWT+HJ3IHNl0gvSfSMMAKHdolYc/rWe64o66GKBp/M2V0cQyYAGToOMzoFcbd
	 C24b6ozhALMevmF2Xk+BbXbc5UavEiqIT192CW1DEbeo+UzWaBjV/oO7zmF8jCNciwmyh
	 n6fDoqTv5b6RwbLHRDxbIQlb/ClykT53kpUuR94rO+dnWhdeVUZVxsj+0TruBC8DW6v09
	 ny9kgdnp5FeqZXrFLRlufMTmfWoNX9sga7k02w9JLLAPS2IoEv8AFKbIHceMByP5VEcgf
	 bmu8H2Dz3xxkGQnxN0CVDHqfqw80IqFLQtsCsR4JuTEogXHA2zlW/bRYrIRBqTTAPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122952;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=oaUoVDVJpA9VBcwPfK2dmRzL/yClZlpZKC4m+tgZtuU=;
	b=DLh3atjSJEd5B7kWh7cmEGrRFr5XIMQHESzChaYXnFFAfAgXOIr4D8uXNyGpUt7XljEK
	 9ZXmiHn+N/Bb9UkSbx5aJKqn/01nMtHIyFBMzRx+PsjE+7OsLYKQE/zE2zVMX1lWNEs+s
	 siEHmx1OxwqYbYqqcm43W0OA4tvcyY/fDpCRMzCKiOcFtXDbXjpoiAvQezDQmTI7hl8oP
	 zVZ/cowcL1+Vn5riv9+bRxQkJz63C0suakpBZkqlAXv130wWhpLJo/QYNnMn7dK/+8sQn
	 5Vl0PCPjbAcN5OO/SzWaf/xuBK+Z2JvbtIfWqgwuxbJEtoYsIlCEkvHVSTEuvLxqTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=PSuvHtAr;
	arc=none smtp.remote-ip=195.121.94.185
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB5E606A33A
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 00:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB5E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=PSuvHtAr
X-KPN-MessageId: 026dcb53-f68f-11f1-964f-005056999439
Received: from smtp.kpnmail.nl (unknown [10.31.155.5])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 026dcb53-f68f-11f1-964f-005056999439;
	Sun, 13 Dec 2026 01:49:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=oaUoVDVJpA9VBcwPfK2dmRzL/yClZlpZKC4m+tgZtuU=;
	b=PSuvHtAr+9MN+zO2oBq6HI4EwaqMwCSE/yBRDJZSyOYOxM78UVYgsIP9KnEccafHnF70c4rbLgjsm
	 OYKzqC3pKWSAzWSmZp5hc3WwMxpKAUzqxWEjiGGlVYeAW7IKfZqo+VicKySxKhOOA2kJ0L/0LpVEr0
	 p/K4RQFmkg0YBwYGDiAajkRJQmfuaIleEKnF9OLwLrxOJAKrJsXN2GR9OXN0I6syJPi8VYMZyNyfwy
	 QLOuZHtjda5pS6zGqGpCQJ2MMVX//CNcQYQQr25JhiXNMzoPT9jWa3wYVVRiWSLb0LWsqnfsMMMF/W
	 NYszoaVmxA4rY+vIjlrgWR1r/xgDoWg==
X-KPN-MID: 33|1GMNhlLb1rGNfDfhQmjUA2YZ6tCllUG3nrQgmmb50ymmGfHtLk2sCueR9xrcI9X
 AUjTrYL6Uqww1qqH5OfcaF4VZsZqYsunb+3jbukaJAyQ=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|t5+LEHYQS3J7Fsf5ej0HZYxXD8pEXyqwq6Ku5K768FGtebtAKzXT0vA0lxaxYTN
 5/7fkp7h7frIfPQw2M8z9JQ==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 024b48c2-f68f-11f1-a96a-00505699b758;
	Sun, 13 Dec 2026 01:49:10 +0100 (CET)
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
Subject: Re: [PATCH v3 5/9] vfs: add some allowed open flags to
 vfs_lookup_open()
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: NeilBrown <neil@brown.name>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
 Jori Koolstra <jkoolstra@xs4all.nl>, Trond Myklebust <trondmy@kernel.org>, 
 Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203035012.3171433-6-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-6-neilb@ownmail.net>
Date: Sun, 13 Dec 2026 01:48:54 +0100
Message-Id: <179712293436.1594668.4357295647901549832.b4-review@b4>
X-Mailer: b4 0.17-dev

On Thu, 03 Dec 2026 14:43:07 +1100, NeilBrown <neilb@ownmail.net> wrote:
> vfs_lookup_open() must allow:
>   O_LARGEFILE so that large files can be opened.
>   O_NONBLOCK so that break_lease() can be asked to return -EWOULDBLOCK.
> 
> Also allow O_NOFOLLOW as we don't/can't handle symlinks.  In fact we
> should enforce O_NOFOLLOW for the same reason we enforce __O_REGULAR.
> 
> [...]

Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
