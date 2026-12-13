Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153260;
	b=Orhvjar8Jr/aIHl1JxqQNqxw8BzuhAnu61HLjouihdztkbxtlN3Zq+3+AfjyTgWjfWpv
	 dsB/tJUGwF3YkaPGLCknvD5JHiurKcQlXEepg6yuvdvJRwL882Ba7wmyGnFNOGVBbNRl6
	 +hDQVL4lsgQFZlyQjSaxf6cSWJDWDOlm+2q2/EWruqHCqEg9tXRySldgBZRd1M2MEiJqU
	 fB1TtFMchRdrX+w+Mq29mgdt2R72mfh8kQK70KgjBAJVJEcbt1eZJLUfYAHRVP9ib1R+a
	 8Vv3tak5CV9PuvB9PwcrgAmPkyu5+x9zltFQe444EhW6tus6tqTIWEppQCO9GGiGzRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tG3ZPZpdYtgZlQ7NKxeZDZQ1hqOOUNn9gVCnNAWD6Sc=;
	b=WEM+pLpl6ZCus0Q+sc3rOYfdCyvGR7e+sioMTmtItzbzJJfYesV5CF/gyi1szyV3DXyk
	 KiNPxpZ9SxZC5fmrv9gHSvW1W3NjRO1vaW3SQmA/Mm9fYgGkvWkJFS0BXvQTtr7gJBTRo
	 JyjGrfUujm4RqRvsKGPCWdAykgQJj0O+FKfXvtdG+JMb0rdDapMuNwDOO2wPxhWmfwhV/
	 60GWkLaYCa8wJpjechlKsnnNdwb4F5L009BYnXxdKlFav1nToXAv+U+wTk7O/AD6HtaHi
	 nLv5gfDcnEAYKDv0gk84maT850YnUpHr+hKbueQcjnQmxy9XcnISIlkLvtRA0f9xwsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHgiOthx;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24BB606A32D
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 09:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24BB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHgiOthx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1342993f8f.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 01:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797153258; x=1797758058; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tG3ZPZpdYtgZlQ7NKxeZDZQ1hqOOUNn9gVCnNAWD6Sc=;
        b=NHgiOthxL7Zmj4iGubNq6US3OiMdYQM97hOEYfAUG5tz9eRVFNPnmdupedE4K7SRa6
         kCxu+ZHkZlfxxYiCVB1ojR80sFUWIOCSb8RAbXHNN9QuDQWWHCf+1IJkJQyEL1+z8pF8
         CCrMj/h5Xri++EBnxpWGHzNyow9N5nZ/OhuXJfPT2JrK4mgMBPxXQ/3WUICMF76eITME
         SP7adLU7zPXTpRPs+Kqn+n7DhImvx6bYaLo4lbzghZ8o83x4z4h5jjrqwuGXBmopQ0lD
         4FkTnXVMFky6CedIJgVoq782oSGfG4jy1nCo0/huSDdJU2OVeWtV6rJaQ8cxU8AwDkid
         p2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797153258; x=1797758058;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tG3ZPZpdYtgZlQ7NKxeZDZQ1hqOOUNn9gVCnNAWD6Sc=;
        b=XL45rUPCUULa66CT9QpLHRn0DgcwLwhW4Hv2kiiu9cM0pDOwdes/tx98X9JxXfjo9r
         6G6c7m//f8IykGJIafPhnACG6G/oSYr8Fx7MQ0+czWP/04f/leBeu/OWmrZwy5sQuGPx
         JNwt+2nFRi1HLwGKcwZoC2jYlMUUuMN2p61Yi3SAELk+Fs5FFORWuG1XwtbFd6hNi4Ru
         JyFEdm+pdu5Ny/o+oeedRpmtXG9YHpbAEQLt5IjYOm+eUGXDL0hdiGOXAggW3k9IVofe
         ZsHRS3/pNXCllrPC2YnAPy6FVavAImSQz1SKggZ0OwZ1BRXGr4aBqqaqmbUa3Ou/DU+J
         Q8vg==
X-Forwarded-Encrypted: i=1; AL+hErF28/hoOHGzROiUTU1DwzZdY5m++kgAnaanYsYdHafJkSBsUYNvlv/5GCyh+mzQaJt8oKhPDtQ8M2VsY+T5@vger.kernel.org
X-Gm-Message-State: AB4q+uHNpiq3qm6t5kw0Hpk38qC8rFZecvJde2LWC0Hv7EAEc/t+/Ws6
	YITREtf+ZXDcOlNELaf0wo818SbZ0g3u5WMckdIAa75QSyzvAsDHIUc=
X-Gm-Gg: AZFdTZe7/6bWve5Uol2Dqpg1I+YBKIPrUZFA0GaINYzB/uOqIUmgQPnlT2MJ6OiyiQm
	v5fqpiapgifrK6Vdb45rOkzO6ENg9UX6I6b8nHSDVaAt7JPHpPUs5MFkDOauR9RAYrWsSSr9R4U
	iM0bhuzjYj2cJ4mbkJvhFCyYd80oJy3GS0ZHsLoUpvgSou+MTCtdLCr/kpVurv7BeRNlXrCp8Xi
	kz+DCsZiblDUMI4z/GguMrqDzt51axbAMFk2+d+96zWpj+193GdLC/WMRVWnkU5MgCq2+fX7DOC
	dVkkxKt00arRbHu/anaOf2miD0eVIW6WiBBkwx4twOt4l1atg82Kpbp7DoNTEhC7ovDtCswDwxF
	BbsPaDGWuVSt2xRes7e9MdenjCcvCmadJqL+AtiLma2wLwi1WfVtFsgRVQ7LfZvis6SOWA+EqrT
	XFqjQ/9G65wXybIg6Yi2TD/RdGG+zqgiziOdRUulvpto7sxjimbb+xpqGOmo6hfFotq3T24cWyT
	MEKKXEI+9jcvtwMc+byFaBjRPHUmz3E4edb7F69FghYTu8t4lCNdRPeq0hZdX+8SE/2ftTFx7WE
	2JE7ZE1MpE3LaZ30KA==
X-Received: by 2002:a05:6000:200c:b0:4b7:6dcb:e909 with SMTP id ffacd0b85a97d-4e4b71019b9mr7694394f8f.8.1797153258151;
        Sun, 13 Dec 2026 01:14:18 -0800 (PST)
Received: from p183 ([178.172.147.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cdf9sm2767757f8f.39.2026.12.13.01.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:14:17 -0800 (PST)
Date: Sun, 13 Dec 2026 12:14:15 +0300
From: Alexey Dobriyan <adobriyan@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jann Horn <jannh@google.com>, Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Jan Kara <jack@suse.cz>,
	Paul Moore <paul@paul-moore.com>, Chen Linxuan <me@black-desk.cn>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] proc: stop the timers file at a privileged execve()
Message-ID: <825ff0e6-d2c0-4209-a2f7-43394650a298@p183>
References: <20261210233538.29552-1-dennylin0707@gmail.com>
 <20261210233538.29552-3-dennylin0707@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210233538.29552-3-dennylin0707@gmail.com>

On Thu, Dec 10, 2026 at 11:35:38PM +0000, Hungyu Lin wrote:
>  static int proc_timers_open(struct inode *inode, struct file *file)
>  {
> +	u64 *exec_id __free(kfree) = NULL;
>  	struct timers_private *tp;
>  
> +	exec_id = proc_exec_id_open(inode, file);
> +	if (IS_ERR(exec_id))
> +		return PTR_ERR(exec_id);

This can (and should!) be merged into

	u64 *exec_it __free(kfree) = proc_exec_id_open();
