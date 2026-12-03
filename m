Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289773;
	b=sjYpGovk1AP+Wt5i9/KHb4cyJHwYYf5SevfvD3FldPt/aUgzNPjfZqoL4T1OCJoaEDFM
	 ZAaq0JKiPbxxIh6TPr/E/sPyw248Iwp1oEQUStx/Tqc2IuNjAe5QsrEKjfgxWbG2ApGjV
	 zg7zS8AN6tHDmzZXsJuAcWesRFLapYM662fZ4tCYhxwlRQNg8RFUDvQzXRvmBfYnhuVK5
	 FQeQ2p8h9Kzu3ZU28ND7K4IhVy00rtCMdRIlCgYn2U7GFEat/e8uY8hrUjmDgMrqJ3Soj
	 PYN5wJ6S98CV6qz7qb0pfMXpMho5dN4UGPPTRJN7QgIl/s+wZjGd6J00ZoyglRPzMeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289773;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=IelF2ebxHVeXtaXqoFiEnl/w4ut7f9eAbZCSqTDGWTw=;
	b=FvZ8wEKOtYirck5YAf1RdqnQN+cbelimmJEaZG1E4+erxswsTQKzcxsadsAZqM/fGKtW
	 UmEdPJOBVao1RH4uhFUMFSC3VngJB4DXPTNK2CP4moQky60dcwvLPnF4+h5qp/HlNYOre
	 b6q/dNtM+wm4k/Sa+5RBuaCjNmsoZAtE0jm3yK8MKxdfssllGgETLnU5g05ZwnNrWn2uL
	 9DGgs6p+SkTVKKZow4SymFi5aywXV+PKiV8x3dz6krdXPFNfkfXJeEo21TjH/Isj/Bzd3
	 44VStxBB193eKRL2jPKUHtbZZwgGfDX2gqZS48PRmtw4ZC+4PXeGPftAtZlDsyY2peA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M9vj9Dtt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2825B606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 09:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2825B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M9vj9Dtt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796289772;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IelF2ebxHVeXtaXqoFiEnl/w4ut7f9eAbZCSqTDGWTw=;
	b=M9vj9Dttzbo99HemBE6Tx/inwE1RVW/T5fPjmyOc1hSGQ7vTh3gCLCVimb0nCSqY7YlzKZ
	YuQ27pEbseuK/k5yoFwqH7bNEGnEziqX+ogV8p93FgVHfjI+iTcehjl3qGD7gbiHCDcekl
	wkeeZRvW0o15qZi3XSmsAbfv9q58D/I=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-546-0UgyCIFeOkKUnqmXq84H8g-1; Thu,
 3 Dec 2026 09:22:30 +0000
X-MC-Unique: 0UgyCIFeOkKUnqmXq84H8g-1
X-Mimecast-MFC-AGG-ID: 0UgyCIFeOkKUnqmXq84H8g_1796289749
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E2148195C5AF;
	Thu,  3 Dec 2026 09:22:28 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id D201F195604D;
	Thu,  3 Dec 2026 09:22:26 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 10:22:28 +0100 (CET)
Date: Thu, 3 Dec 2026 10:22:25 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+d608d486bd3b7062bafc@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] proc: use pid_has_task() in proc_inode_is_dead()
Message-ID: <axE00Wj_a4LVpH7V@redhat.com>
References: <20261202175210.4123870-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261202175210.4123870-1-zhangjiayi1014@gmail.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/02, Jiayi Zhang wrote:
>
> --- a/fs/proc/base.c
> +++ b/fs/proc/base.c
> @@ -2064,7 +2064,7 @@ out:
>  
>  static inline bool proc_inode_is_dead(struct inode *inode)
>  {
> -	return !proc_pid(inode)->tasks[PIDTYPE_PID].first;
> +	return !pid_has_task(proc_pid(inode), PIDTYPE_PID);
>  }

The same change is alredy in Christian' tree, see

[PATCH] proc: use pid_has_task() in proc_inode_is_dead()
https://lore.kernel.org/all/atObuVZXbl9n-zFq@redhat.com/

Oleg.

