Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606808;
	b=TedvaIapIFNhBpMWRr7EfUewildVSorLJvMDZH2G1wGeMoQ893N4toplksMmo7jb8oYx
	 /f269KS3UdrndjWdVKKHoe1tV0PrRT/CBewnQwjuCo5bmvXVC40tbAyzbNcmy9Teo3q90
	 S8RycJz14eyifDSXArNJLTmXz7REmi5ajCRPqgycq3HDWY9N2KzZZRINBUKbMzNlQpoou
	 e8EZEO4yeSWD1jLYOFNDoKvKMayAMnMs8YmPWB02PcjHTGMJUvAibKFTY9dqGJoM9cykq
	 FbpOW033La1lqRCoLMy2qnJdyCeQnjZKNG0AOVBodi/DqPM+8OY/iSEpwpRq7TIinKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606808;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5MJVqRk0O30AxD35P2OlSUEHyX1Y52Z+pyx4JML+hlA=;
	b=z2+dGDmfl1KhirUvBH5/UcQu7kIQ+tQ+has9lqSRfyNJkm1dyQxIra2o8DNbYAs+w42J
	 llkCvQFA9i0M2Y0957+iurhxgGkNm1NSk8emochSS8RygrfBlnZ5EVVv7urgWlNApd7KS
	 E1NqrbyCThwTH5Pyi3P9YpX60RorpSSjcNqJ/OFF5xsUynbtMaoINDZx6nG47R/5Kx+te
	 49RUplhDPFLDlyNfC5Xxz/XjbOpS8hVerldzIycS5zY8q9yePpGUTAbaX6/uSxnhKOutR
	 sAge121UtDvhoOb4G8FAjigNcN6+EWQclOJd3WxJrg3tDKvBkKrNOGykMF1xQn9pFoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=iFWR3djW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V2mBoft8;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268B160A5BCA
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 15:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268B160A5BCA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=iFWR3djW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V2mBoft8
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 87D96130083B
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:13:24 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:13:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606799;
	 x=1797610399; bh=5MJVqRk0O30AxD35P2OlSUEHyX1Y52Z+pyx4JML+hlA=; b=
	iFWR3djWU8V3HRb7igPFoFFvTcXJ40ksduDboBMKe0LpxZAWAarPKv12SdDA4r/5
	vqa091TwycjYi1YJzQVMxCfJL0aoR9a/RJ2xUKMwUJpp+RWfhq4pLx1Oy5XEepu/
	IvwQthd8j/ZyFar7H1g2rJBjW+UCtTrQ7UFlboXHxAYKPUixgmfkJuA1M0rgZN48
	LevD+hoz89lbkLtvO9kFt/bL6ydOnGbTv69tvI+YhMNJLN41yCm8uFDHpe8IO5qA
	0M80i6PExHLOvF7WEMLa/6LW9sXQ0pYHVeIuMAiiYtzWAZWA5FtbRJgeJ3i8d9sO
	plWfmRV/0UaK/iXxWXC50g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606799; x=
	1797610399; bh=5MJVqRk0O30AxD35P2OlSUEHyX1Y52Z+pyx4JML+hlA=; b=V
	2mBoft8zwayeUhpgPDeCcdFexB7EIcdiRimkUY5NolARnQutDIp9tIrlWglkeFlC
	rLxrjros9Cxa1EuLjlzQCblouuLYmv3ye0J/XybktOHkDBSaPcghxS3+mnLq424e
	cHtFzJ3BhclIwE9MMF6LpS8jRGhzshwHEMjyUcriZA4jGvlOem2doxeI8Y080gTJ
	mzvvqY7me+KPVXM4664MyW32WjMeiEKi63hRKLDtNkWGfT3/+JWIwYWI1mXQGznf
	ERsB22Me33/XIvIVXUAX3zI0Dswb9vyKSahLqgFLTQKFMXXnVs/eo9qpf5alNWco
	hbfiu/M6MVQjtpTH1lewQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606799; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:nkTKAVC9pUytviMNZzypPtQbIBkn1ew4OVldWDveiQ5gP4s
	EJYHHtX6oqT7xdztfLyuAFyG3nFw0X8FGWKg192a+HDjlShwZrYQKgbcDMQ/PrPc
	q+2apsUiujW4Huo41XmHUk44U4i5Px7CYeUVN+qYFqUfT3Za/FKXV0S7qsehsRLm
	vpKU2Gqzb+cdWB1i9VVyXHdkdGXF8EAoYnv/pApT/GTlceg9W5tDajI+Dqbirwqg
	ht/7ZXT4goMEZqZJF2U9W+gkKs75wFMJe4znNN/CzloNSrrr0DymxhAtXpszzzod
	9KAL05xT33CRlf2WGTVjAL3rEUEqosNcxkC01lg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TTQaE6+6A+YVAFqTWHIDOuQHOF3xI8zhtxEctJULw0Y=:xPO/BDFt42Kbqe3FycrCKTV30LtSoTVhZcWN6lHw+fc=;
X-ME-Sender: <xms:j00la5915k85bS5MnsiR5RVrLPGYaAfSpgf4lR3XVG_4H-GxwQOKsw>
    <xme:j00la4jC7z60E3flbObA6ZOQcKtxHRK8lns4lUMeZNWKXomMVv5x0eDKQK0YpxP5j
    -fXm1EUd9n6u966xau9k7J9Q91qBokm4TuDD4PYgD0Q164F9UNKP_3U>
X-ME-Proxy-Cause: dmFkZTE1i76/kmJtL5kxBjaIUXCjo4ZXCj8IfMJJNOsZ27AX9Epuzmf2Wenp2lGjUX9wh9
    DEM89FHw/xBZr36HNf+yqA6xoDllAFTN9WyAvXVQDibl6QLPh6VWuE5LT0bO9lPi8rWZRC
    N1rE5mSErW6cPoahWybOufiKFhBM7bOS6ntw+XmeKEQ1q9wHJW21amffVOXPzDj7LItfIS
    pbkzL5gIn8U/5R6SNBfhAyrEZlp0H9Q2SOa4bsQZKgwbDZOjdKcrK9WKZrcI/EYHG2RetM
    +14QpZYFo6AAnh7PYO7sDMKmlT1MuptYbwuKcHhhr4SLOYhGeUs8g8djWSWIgejNcQpshi
    oC/fB4OGmcO0B5OcVUkR9+wcCeg5/h1ysEoKiQYnWabthNH1Lo9cxYN7+JGmAlT1C3qnAe
    y0SM+svfdWte7LhS8VvwkMY6H2fiQ1YW4ojZ0H0R9bfU2YaT2gqp9q8hZXomYS0XxQNBY3
    f/uuIHlB1IeRoO/+RdxKXK7K/as+NcakG47Noiqtjlxjme9NGOvVYOmlr8OwDaZtayuR1P
    ORdFvuZjnUfDIIQ9xon8MKXnNg8cKFyqZlw+Zm4Q1gogsuceQoMMDZdw1oeq8x65Ic3BhQ
    qFQb8wOeIjcQZbBeV+oqU89ZZJRJsFMbc6iZcZQOZW864vkQuxTFoZ/uFyBw
X-ME-Proxy: <xmx:j00law0ZvbZqXS5_799AWRjbDHVQ4vVfymkw-0UukV-WC50_2Z_oNw>
    <xmx:j00laxahaqSxbAfJYy4oJxhsNnP4tOi_s3GlFiPjzUCVguk-yIxyqA>
    <xmx:j00la-7P9FPdoHE1FLNQ1c9-vRRt78mI2dj-TC4pQesKUwDtdFdN7g>
    <xmx:j00la3L9cCT5dgYOyPSRZXyeFelRz4eWoiAsULo4VDr2A6u8mgt3kQ>
    <xmx:j00la8i4rNsA-rsDuZ6p75LMIhi_2anlp41_NUEWBufNi9wnoOqCkFS6>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 84AD7B6006E; Fri, 18 Dec 2026 10:13:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A_jicILu1-_c
Date: Fri, 18 Dec 2026 10:12:59 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>,
 "Chuck Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Colin Walters" <walters@verbum.org>, "Paul Moore" <paul@paul-moore.com>,
 "Serge Hallyn" <sergeh@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-security-module@vger.kernel.org, keyrings@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261218-b4-ofd-seals-v3-8-93593b025d9b@bacik.io>
In-Reply-To: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
Subject: [PATCH RFC v3 08/15] fs: take mount_lock in path_is_under() only if needed
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

path_is_under() takes mount_lock so that it can walk up from the mount of
the first path to the one of the second.  If they're the same, there's
nothing to walk, and is_subdir() doesn't need the lock.

This is for F_OFD_SEAL_BENEATH, which makes every lookup that starts at a
sealed directory call path_is_under(), like RESOLVE_BENEATH does.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/namespace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 07a5e47ff1675..aa51ee0e68618 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5015,6 +5015,10 @@ bool is_path_reachable(struct mount *mnt, struct dentry *dentry,
 
 bool path_is_under(const struct path *path1, const struct path *path2)
 {
+	/* mount_lock is only for going up to the parent mounts */
+	if (path1->mnt == path2->mnt)
+		return is_subdir(path1->dentry, path2->dentry);
+
 	guard(mount_locked_reader)();
 	return is_path_reachable(real_mount(path1->mnt), path1->dentry, path2);
 }

