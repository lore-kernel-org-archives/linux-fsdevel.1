Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280747;
	b=PyQ+gZzeMtY2dd5vPr2or5AfxUt6LdCEa1tdljDTG2mkyhHI/eRy5FC0GeaU6zNjAfmw
	 +0iHrYEDmL+JczXmlmBoRIlfVRDFvrndIgrWAMuapG26As5ZGdc74X3vWWasWWA/YE/Hp
	 YffSlMR+Ln0E7UCZk7vXvxXeEAUkM86LRW36MAGD3lxaQ/IvtCjZs9xw6yZFtktHRl4Fi
	 ci5ZnhySoq9+BNjX0aokKcGbOgz8bpqsVmOu8dSpFc1SGfwhdvrBcZeXRE1wX47x/cwWo
	 9ktA4YIKKaxuW5A51Ah3n1EelqYQSZ9bkBA7ZQ7xeR+3uBtfeeASdsuuZb0cjiMCS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280747;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=l9W/tuNlkuCaC6d9jOuPTXjBlPIwJnxzjYhyGFeBhG4=;
	b=TqnfqAGZsX4hd5l/glLJr3cQpyJdC+pizL3J8bEXWxmPV6qSwnNV+/IC64htq/JBjBXy
	 y/zthjv3KRMyimWs7JermYsNpyoLG8xSTKTMe9wQihu5y2XNBka3VDZVlFCFBmxrwb56w
	 QwAx1rXSsweZ4j3j8yQHxgJmwnsXKu0yuu6vb9vNOckkK5BRIz3VmdnqUW8uDtMykB65b
	 0ckUgjAKcY+zW1JUgYJuv+120T16JbcpjH/6nGebBB9x06P8sDaEfv4rM2Sxb4qbfEb4l
	 tbfKaUoeL+ERrZkKe4wbeM/fnjBxxs9OwagcnKQkjvyLEgtchAKOAUF/HTi+5ai+rnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=ETdhnMb2;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E225D606A322;
	Thu,  3 Dec 2026 06:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E225D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=ETdhnMb2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1796280701;
	bh=l9W/tuNlkuCaC6d9jOuPTXjBlPIwJnxzjYhyGFeBhG4=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=ETdhnMb2Cl0EWsO3Bmle31wHzYovFdIO+caBF+H4aOQoJRao0ETHrlLoEAguFmW2a
	 KJL9L+hrgFgaDzLNjyTpgakmqykxl2QXivy1kwxBK23z8UykmedaAaVfjH9o2Mn/oO
	 d0dzR1HoFcQ8FgervSFNYKyFMhlSy/q4ZXW/OXCY=
X-QQ-mid: zesmtpsz9t1796280694t5675e76b
X-QQ-Originating-IP: mitQjfyVdRQmAC1BxViOIDJ6IZhOvnEdm3sO2YGZ6Uk=
Received: from szdytom-matebook.sustech.edu.cn ( [116.7.234.233])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 03 Dec 2026 14:51:31 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11429177483225884794
EX-QQ-RecipientCnt: 18
From: Shi Lecun <shilc2025@mail.sustech.edu.cn>
To: Christian Brauner <brauner@kernel.org>
Cc: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Seth Arnold <seth.arnold@canonical.com>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Alexander Aring <alex.aring@gmail.com>,
	Jan Kara <jack@suse.cz>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Fengwei Zhang <zhangfw@sustech.edu.cn>,
	Josef Bacik <josef@toxicpanda.com>
Subject: Re: [PATCH v2 2/2] apparmor: mediate file-generated signals
Date: Thu,  3 Dec 2026 14:51:31 +0800
Message-ID: <D8CCD5658245D59B+20261203065131.351607-1-shilc2025@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA5F08835E9B673D+4c9dbc21026e6b6ad4acb1f90255da95c3bbc0b1.1795434950.git.shilc2025@mail.sustech.edu.cn>
References: <CA5F08835E9B673D+4c9dbc21026e6b6ad4acb1f90255da95c3bbc0b1.1795434950.git.shilc2025@mail.sustech.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:mail.sustech.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: N/EN6P+BmEaf/CBMRrjYFfTe0X9Dj6JJ5aS/FQqew57XX+FOixiNFXfB
	nKc7WLa3gpp0ThUFqn/A5QZ91F1lnTzsgdbK6kSGkTSlIFG5HnR+sj5XLJRs86fGVezUnMp
	eCnt1UJvoRUP9jTxDXzkYLHk5cp3Td5D2J8y1fGm3IwZhchGfwtbiSKAkfILplh54dig7/L
	Pri4tp0e2OmsChXF4a2xgvWhQJ2DLreR6byA26CbdO0XCCoIJ7U8RtXKS79uD3j3g0X3bCJ
	XoE22SNgOA4L3ySgWYGHYubywgGtfxz4/IMGEgDQFXJf2TvLP1hGe7+bdwi8Hu4i/Q2pu8s
	o6TJG8eFudoJ2DugpfSgpLnwCXry9hkdnU3T15tsAhgz5yBUNpqcOvswGuY4HCGQhzY2jzU
	68QPRoFERIQXDinRv8iEzr5oayq58CLW3Nn3YJEDuhvF9oIqIpW9oYMmvDfNg90cUT1jitE
	DQEuU0bl/LArJPSWkXWqz7GwtXnRJ3obK5FGibAeYWBAVA2Q5w7IfS6KknOpPhvfZrcc4et
	5QxZScQ81+ieCb7wGeu8qUNOy5QS0Wt4PfJdtsw1O2moIQ6taGm+qx6h6Ci9gG4k/LRytNG
	4cqzOZ6EAnS3QFqCEBp3pIPI5Iv0NGNSZUMmWdZYnN5kMG8A6IjV3FK07uIMt8v9dxYjirB
	co33UG4pEVBbss/k9sOFVoqJfR1jMxz4I99dGNw84VLdq6IBuGCvpN3R8psDpWNUKtXaX5c
	VMQGsgq332e8WaOjpOYdGfIMPYf/jzT45T4sAjwwQzF1CI7O3sW6mB3s3NoPXewcU/yX6y4
	qT9TSUuDwWXa/HaRDTraHmhrAVbzRKdbE99VPB6se2kXgr7OIdPAPn3gRNGZcSHatINKybu
	9M/9pg9lWuKb0xPXPJoLl64C/cZ/bwxxiMZyIhe8ONUxR2ZU09wzUrVaYW9sdXvyAtCXHMf
	3wzaObwMJG+WXZisaF7G6nXk76RU1tDk9yItlX6aQGeWLmNCjVuASQL142vCxv0TBJZNwPh
	mSM7MMLCP2TJPxdD/X4PEIR0BOUl6jgd2dXdC7nA==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

Hi Christian,

0-DAY reported a build failure for patch 2/2 on vfs-7.5.misc. I checked
the branch and confirmed it lacks 8a1e6dacbe37 ("fcntl: use
cred_ids_allow_sigio()"), which adds the fown->cred field used by this
patch. The v2 series was based on vfs-7.5.cred.

Could you drop 3b7dbbe4a564 from vfs-7.5.misc and queue it on top of
vfs-7.5.cred, or after that dependency is merged? Patch 1/2 can stay in
vfs-7.5.misc.

Build report: https://lore.kernel.org/oe-kbuild-all/20261203053748.d2ZDQyMn-lkp@intel.com/

Thanks,
Lecun
