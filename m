Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201336;
	b=a9jxjj5aLPcm3mBPzmLD5QK5D79rQkt2cOoAHCdHX5Eoo4g26A7R2gYsMuI8WW6kJG8W
	 I6H68wUH61f/ReMEySTvHubreTKjIqNfKNIu/AehqwzM2CtPEdH6vTQFUrN+eJEKbxlsv
	 1RCNjVKw6fuV3rfZQhG4hT+RMw5HDigLMZsZVe6PsGkdWee99OGlCRSvv1K9R3gAqfS8C
	 eI2RmnTgVN1hvUVyOkLbPrt+frxUc1d47NYYten2gTIf3OUAiD+8/VVPWSwUGXsEXitiQ
	 Wtyc8/lp3osgvPQ+0H+j0drHETSmipNpftC3tdFqeJUSX38/up2iY3c4wQdy3soAFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201336;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=uGHqVjEr5ntOV2zmriu/zMgmwjWgeJ1IZr7BcGXUODY=;
	b=dg7oRPumyBuJTsN9xeU0AN5Ahkb5reM+Y8ZEbVd6vzBbnEfIvS1PaGCDZUjwM3+uM1O3
	 BKfCP8mjHvoGQuWEYuu8r/p0YxWEoMIOYW6tSt0W8iacZ7L6FlKUep4KRd+aT3yWr4nUT
	 EGdL7WGrBZlbfQO4okwcBrupLov9CDSdWiWVw7dby8wME2r8cfdkJlzJezJl4PFs8ShIH
	 ct/yhCSelrtDBcMBpeQGjk7LVmLmK05NUbsLARdiC6d4i/P/iWn4QXrgaz0gFnw3Lr03o
	 8tebxI5/Ebzmm3Y32c8RzeVkv4OZaZD8rWuRuhg8SRTP7HBTnIMNAYJ/5dXLbECLO4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=KO0wMXTB;
	arc=none smtp.remote-ip=195.121.94.183
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFA3606A31D
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 22:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=KO0wMXTB
X-KPN-MessageId: 7eea88fd-f745-11f1-8e60-005056992ed3
Received: from smtp.kpnmail.nl (unknown [10.31.155.7])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 7eea88fd-f745-11f1-8e60-005056992ed3;
	Sun, 13 Dec 2026 23:35:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=uGHqVjEr5ntOV2zmriu/zMgmwjWgeJ1IZr7BcGXUODY=;
	b=KO0wMXTBIapAfk8H4xR8qrpQ4BiE6JnWaCo2f/OAE/B4CoUW6lPptVyMMHeKr+saQRlmTKHNeMm7S
	 Suo1+7B6ufJC4FJIuPBaoThl8nN097Jj7+UmoB49G9l8WQtm6fsNolyngt+2SyKV/wRZ890mjaDu+O
	 DU6K+aMmv4SVFPxenQwy1fDmn9MiU1AYsgSpdrZmEllHXREyaxGiFfnDQCBqF9QBGCn0HdC3E+/w6J
	 IVulmxvM/xcmVnH6qyS8y5Anh6pNirjUs0bCiQcqZRiA/xIJu36ewgF8Ph7ns9HGvraqFpHxztHwi4
	 hAwry9jxrickUbWEFQV58UvNLQ6ZF2Q==
X-KPN-MID: 33|a/WH8sq1G/I2nGTVoZb6KLf/WLQ8LLSBhDt3DMe4EeIOP/Xoq51W8c3DAiXvgNA
 eJO9xsyqoVJHtO7UiCh8+beiZfOGxVscY1dihjcbw0+0=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|w1Nj3aGJwqqPtGXfjgDV6IdQKQis4tfr8Jxzb3FfzEivZT9eHJ+Y/KgGilrzEw1
 M2yzxC/qi7Vp/dHKgfbwxBw==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 7c2f652f-f745-11f1-92e1-005056998788;
	Sun, 13 Dec 2026 23:35:27 +0100 (CET)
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
Subject: Re: [PATCH v3 6/9] vfs: O_NONBLOCK|O_CREAT open shouldn't wait for
 directory delegation
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: NeilBrown <neil@brown.name>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
 Jori Koolstra <jkoolstra@xs4all.nl>, Trond Myklebust <trondmy@kernel.org>, 
 Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203035012.3171433-7-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-7-neilb@ownmail.net>
Date: Sun, 13 Dec 2026 23:35:21 +0100
Message-Id: <179720132147.1620716.1559517148545641329.b4-review@b4>
X-Mailer: b4 0.17-dev

On Thu, 03 Dec 2026 14:43:08 +1100, NeilBrown <neilb@ownmail.net> wrote:
> An open() of a regular file can block if there is an active lease on that
> file, but this can be prevented by opening with O_NONBLOCK.
> An open(O_CREAT) of a non-existent file can block if there is an active
> delegation on the parent directory but this CANNOT be prevented with
> O_NONBLOCK.
> 
> If nfsd is to use common VFS code for open/create it needs to be able to
> prevent this blocking.  It is conceivable that a user-space application
> might need this too.
> 
> [...]

Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
