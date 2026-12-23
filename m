Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030545;
	b=Fm49hOhefRzC5yZXmPN/ewMAPth5PDggh86S0eGSSPFF2Z3We6Vo1ELFs2K/YyHBBGjQ
	 XgRCp74Q0XGUNqQm9vP9GKR7cmQw1Pq8knAi4q+wGYgA/JU+mgoVpua1Kl9OGIZuY585U
	 JRoJh+92kljuaKUUbkUdZDP7fBWVl8i/ImyMeW8ohCdUs9I4pS9BFgNEyi2lpEgPFk3U+
	 0vXeuB8HDParao4LPoijbwuA9QauF3OAWO+HZAZ6WDWdtaFPCmr2411IH71ato5H0ey5h
	 3k9gl1WHS8hbxmGd6eq6F2r053mjxHEXfB26eG7GxnNAa9GTNF3ZWJ8UbjBo9VQpUEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=X1OrJVnmFsK/82ckyq9MiBRoO+vbs0u9TrD/ZtGo4R0=;
	b=WNBsJX4PtSRM0DEXhqy24fRxAOtcSCeDcKGq2I4ipqVikm5SzXZxjVO8FgNBEcaJ3Mcc
	 qJ+lEX8zYqvmLjH5ASu1S+Pty0sOymVE2QsrFJSrgDKQ+k5L0VWeVI7GZhG0/lyZMzcIr
	 yjzOB9FZBiOMXXKlWB4NnuiAIKr/BvpW+UYibNZbnoFUDHSdWLOmxmel/rU3iBorFVypJ
	 /z9mrPaJBZFU/gQz+3OLlO8h6a5RsGoxiOOPDWuH0s9g3Nj4GdQBI6q9CUDok7pgbKnlZ
	 Z+0tjsO3P26iD34lr1LwAnjQ/sXJb5mK/lq6IdclNsdR3Cf3LS8Wucp8i+jV2vP1qGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=EN+eYjf9;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5E7606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 12:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=EN+eYjf9
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94caa6bc4d1so199184985a.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 04:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1798030543; x=1798635343; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1OrJVnmFsK/82ckyq9MiBRoO+vbs0u9TrD/ZtGo4R0=;
        b=EN+eYjf9NS1MmsfeMvDvNfNcoI2Q1qaIAIzWx+goazBDfC7oUv/WSOlWKNUSIoBApK
         njg8bYsiFM/Rr0WyHmkVdzDewu52wwicJm34oqsprROZOABTf0JTnxmq0r2uqLC0UbGT
         840EgzhqA0M807K258TnUxG/Y6AGTBl9BGRoebghXDDbRGUUKhnhNzvDpmR9EfuTgeA+
         Sj8z3ezK+kxmniSlVVEYnbyrF4kts3nCregigMkGXsn03tR6AfMN4Ruz6CIjqlP99nXg
         9NIk3DVgDAkUrstArZHDyMkz97e5Az2jt322PPM2gz2FLGnAkm2KzX91B8FrkQmJUCwe
         kW6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030543; x=1798635343;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X1OrJVnmFsK/82ckyq9MiBRoO+vbs0u9TrD/ZtGo4R0=;
        b=sYq2O5Vw7ShTXrilI1SewRoZ8qEbP0iWLSUDsKz9YAW00KlYnVy3Dy02H2QFdKubjO
         PSVo/oIkiNksMAR3VbJdK+F7xYLclK3CPRIQNePn2GZCF8CDOZ+yKcB4hBqs/DonsVNZ
         XrwF6c7wirCS3dqsOG16dYo8W5X+oHO1c8fp0Da9okH5sooqFgvGwPURckRAvtU/Br/2
         70S40e5TRXVoEw54ystxfPsaAOwaoZ2N4HjZ1nBeetEK+8hSJqfSxJajcuQDA7Nzcc/l
         W6XYOVfJLZhlucioQUQ9XNE/xTZFrj5eBdUKdw6JKOruavu84gXMMwhAN2X4dMrsvuN+
         QgFA==
X-Forwarded-Encrypted: i=1; AL+hErGycf8NLyok20wqJqk1bjR3JloZM4FoAI8fECHE1u7zmMrm2DImrVdCT/sXwcreUShH7nWfL/UkbjQWGucW@vger.kernel.org
X-Gm-Message-State: AB4q+uHBmxdmhsuHSypaqOnddW1TWfC4AM1O2g684zHGypYzLXxa1gVx
	sxSvp/c3/PyXq5dPZi/1fBgp71zYQdPpUP3uQ6u/7WXgxdhNdbDFksHvHF/UqhviP8E=
X-Gm-Gg: AZFdTZeh7ytlEKZQ1uEPCJlHEJFYSg58C0VD2QirTFztTMBdYUW8yyGcOM1nPXLq6R/
	bF/yAIFs8Do9E+aIWI2ePkaEZ8JILlytBIHomuH6qrE22426HNeJWOQyYM27hYglcsQdDVoxNxb
	jlUaUphrwPN5b0ft9cb66C+AEtxR4PTQ9YKUSxpAaeg3LHk2w61zFTdywx/ARiMjU7vWbayClzL
	MRZ5qUPcqBXUFSM1vm9Zk92X9u2900by7qFvRZHX2J1nvMF6G09MzAbsXcrKH6H3fMxXDgRiaSx
	zmm2qltgDlnRkPhBCBugJHny53gD2+asDIJm/WnR4ooQ49amULKcLFgYJdvJSJi9WmjP6+dvSvr
	cqqf7+X0aT+M46JUfS041SnBSGeqzW6yara1OnqhIIGA7yyrMOt+N0UuRsaztLLi/boR0hBzxHz
	IsUIAcpMzCjLMX75EBq5cEJO6LF8DxS3dKTecZW+x5CDcL9q8mm+v66MGvuv9RDqe77/z4Y6l68
	ChrviGKffZ9n5W2h5g4oeXdaBURXYlrDA31ca456T0s4Ys1oPXLbeCHNav/+VozGdSMjC52alET
	gk/lusXN6hTarobh/a/JKNN2LqJiVGEsQp4kmEOsmIG+2mrhKrd3ihgiXbkmJZ3nbBA=
X-Received: by 2002:a05:620a:7301:20b0:94a:57df:83bb with SMTP id af79cd13be357-9562926480amr677095085a.12.1798030543353;
        Wed, 23 Dec 2026 04:55:43 -0800 (PST)
Received: from [192.168.37.1] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95409e1bb06sm728932785a.36.2026.12.23.04.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:55:43 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Mike Snitzer <snitzer@kernel.org>, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, linux-mm@kvack.org,
 Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Date: Wed, 23 Dec 2026 07:55:41 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <41D6A2D4-26C6-4DD1-8A5C-5974BD17E975@hammerspace.com>
In-Reply-To: <20261222070233.GA7845@lst.de>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <aybV-VcjXdxKfNNf@kernel.org> <20261222070233.GA7845@lst.de>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 22 Dec 2026, at 2:02, Christoph Hellwig wrote:

> On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
>> Can a maintainer please pick these fixes up for the 7.5 merge?
>
> Only 1 and 2 qualify as fixes, the rest is still as controversial
> as ever.

1 and 2 are fixes for released kernels. 88d6f128d06d went into v7.2, so
2/5 could use a Cc: stable # 7.2+. I've read through 2/5 and the locking
looks right to me.

3/5 reports the counter that 2/5 repairs, in debugfs. Jan and Jeff have
reviewed it. What is the objection to that one?

4/5 and 5/5 clean up after a commit in nfsd-next. 3f35598ccbe1 makes
NFSD sync a split stable WRITE once at the end, where v7.4 syncs after
every segment. The buffered segments lose IOCB_DSYNC, so
generic_write_sync() now wakes the flusher for each one, right before
NFSD syncs the same range. The shared page handling from v13 isn't
needed to hit this, and it isn't in this posting. You thought setting
dropbehind without starting writeback could be interesting last year:

https://lore.kernel.org/r/aG9zIQTuMqmfauVE@infradead.org

If the concern is a core flag with one user, is there another way you'd
like NFSD to do this?

Mike, you might add that to the 5/5 changelog, with the kick counts and
throughput on nfsd-next.. I think 4 and 5 should probably go through Chuck
with an ack from Christian on 4/5.

Ben
