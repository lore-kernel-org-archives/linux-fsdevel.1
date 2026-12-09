Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788895;
	b=SKabC9uDvCnvgLuTbJAK2I+kbPyCwyEQolJcKXiDBcU4B3xkMUxGRmBO2jk3jGzV12Ag
	 UoW1+Uh04sT5kVqQOQnYnR44IiT3gqVspk/Y+sdTzDrW7yfYS98CoYTk3OgnIBKnmRKbj
	 21YQ63tSbdyyERDa5lyewesbZSGwZdd4weqmfOYPykdhf6a568pnEGG4vmVnrTbrrZP89
	 sStNbd+c/jLfpCpFOF0tnM//hMr3st/jEsoFdWFdqnnbKJrHUpJ+HWK8pU+Fn3G1ON7Os
	 msf8GonH3ZLFYWzxeqK+bQK1Po7fcm1Qlk/0HGJZP9Y769fd0nLDOBclFgGisXeTx6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788895;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=c5BOM8fiXc0hyFAwn7EH5aLnve5IpvQ/sPpao6+vLN0=;
	b=JC21tPfZiLObjK2aITUwn0t1GXRRSngQHARTjHQcGCngAO2nTmI6u+CK0JdQ7yvBPSC9
	 hPfT+/sMyE6fG3anH+M6zrnA/3GUiZ2DGywGjSsPRUo3kUYRqn0h4Vqf/NWkeFQE6Rbfb
	 HuirdSVa6juij0mjQr2mziHV8UjQT53hri6zfprpeoKzA4G8DpvSfADY+CxaosDf1bZTF
	 DGTC5iLjRSK201KrV3ovt1FjlW/5uZ71XHjqSK8uRStfkryK20vuiAlZgVb1qxBNU8PBS
	 v0VncEeemz9WvDvgjCiE1UZfxBxdyzX1wTx5Ti9n7qQZ30k/YFbCoCJ/VZ/tnZEiHBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=greenberg.science;
	spf=pass smtp.mailfrom=greenberg.science;
	dkim=pass header.d=greenberg.science header.i=@greenberg.science header.a=rsa-sha256 header.s=fm2 header.b=LjSWfYmq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZkNqLMuJ;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95314606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 04:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95314606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=greenberg.science
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=greenberg.science
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=greenberg.science header.i=@greenberg.science header.a=rsa-sha256 header.s=fm2 header.b=LjSWfYmq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZkNqLMuJ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 88E541301231
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 23:01:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 23:01:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	greenberg.science; h=cc:cc:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796788892;
	 x=1796796092; bh=c5BOM8fiXc0hyFAwn7EH5aLnve5IpvQ/sPpao6+vLN0=; b=
	LjSWfYmqcJQPPLM+C0nHSgyq/mleRjEQ5sB+aIXkUDS1F5Zj9lVYPxmCyA8d90I6
	vOBwXhGPy3ETvBGmmtq1+ge+iWuh7JLw5ZNgZBecPUrzirb2Csvw9blRku/NBJd7
	ZzAn+PfgWct1DtbtzWsQ1nUpm8UUf0Z8zKUV1/WWJdGYZy+9EPaOG6T0sJdZ0wU5
	2/NEz/01J50xDb52zaykOAwuhPxGLB+/ncP4hw81egniLYGwQv769rlNPFuGrVwk
	iSEZotZZfErpKAiVe/MzBmWFx3irsxjUhC8Y1/UGZ8rN/uw0L4RQcXZa1VzhUU+9
	DmOoA3au8AMWAnBS8TFzQw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796788892; x=1796796092; bh=c5BOM8fiXc0hyFAwn7EH5aLnve5IpvQ/sPp
	ao6+vLN0=; b=ZkNqLMuJehq4bCBKUgl73dMUWpawsTuJ5ayzZR/vIOcSYfCKVMR
	5GEE3F3dZFYxaBFqHw6Egn9jqeot/omkCkNp+pcIOhaIVHspkw9xYi97Rkze4V4v
	HgfRV6iG/hoVO4anRWPQMwoPQ/TjlOak6zP2f58FnLJgpEPQU6UYP/dVCgxdHQHk
	ItqEzfVLQeOlbMiC9peB1E0vc213pZEwPbFiu1f2s/lYl7CJWBxrmx2RubddG3Jw
	Nw8nzc1OumobzGvNKPjhGdIsaNcHSgxrQP70q0VmZMsiwRqRYjCAmPnndayVUGi3
	oeCzWSxLdoFUWsZ7XMIvlRos2Bv1St+7Oiw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=greenberg.science a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796788892; d=greenberg.science;
	mf=PG1pY2hhZWxAZ3JlZW5iZXJnLnNjaWVuY2U+;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:zz/Rw7DprE6UKRnigTlCeYREjCPztzIR3qxWaMNS44noARH
	0Q6gdnEXrTokSuD4DyqnvUzIOFfhWz4o5lvoe2u30tEBDovMjOz1R5RiNHtIXUEI
	H7rQ0S/B5T82REL5n0cz96KU12C2xFo9eboyNGTiHsgGgO6Azq8+U5DfpVLWgKzP
	d6MbvR7MWhIbEsa3Y8Vd7BpZECmmDFVQ8dEVU8L+gb4McamVsNMpPmVXY/5aqfoz
	084dEo++0skq3nwXdQBJM4Q/a49uUHSiOa+rn+JP/npL1EQA7JtBg4csUVvEaL8V
	dHXXjnrz1taL94lecvHAoySnXzkKuU7jN2+MmUg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4Ay4kQOwUdQ57RfXjru98pykczwzj5d1pZz/pV6sVPU=:c5BOM8fiXc0hyFAwn7EH5aLnve5IpvQ/sPpao6+vLN0=;
X-ME-Sender: <xms:nNIYawG6cGucpb_mf9kZ1Zx7uQR6iRGjDfp6Y1oKzVx1BIa1FJQabw>
    <xme:nNIYa0xmnqsREyIhieaCOes3Qt6WRwjftOUg4k872cH_OEAJZAfFjknk7aSITYeuE
    _x7cSY6O-lyPp4DzBNbMxh0mmb51horquMFTyE_u8vmR9JfsC95SzWJ>
X-ME-Received: <xmr:nNIYa9rpVCBIhh4Az45t3w-L25vop68tXqob_VBH5ZVVOk91ieDW6WVHtJ1Ka-k5guyxmDz0of-X5MyVNQDb26w>
X-ME-Proxy-Cause: dmFkZTGPNrmooh/47VcyO3aKt0gheieL8ByL1w85CFDZMySxV3d6oKJ41az1OQUrkaPG0M
    ZuCClZGY+0vUSgKMYnZhEJ32j/FkIuozeGfYgw9rvkMNof6V3IN7/ThGbwViAjNhrPaqCn
    UtP+yICMWxh3+nsJ00Y5vLHxuCbUIff4Sork8GXgSjJdhl5Tk7ieBAcYViSEIOSeoSZPTh
    bR2ePP/WuttnjMLa+Fmo0P8MOx2zko2i8q+lOo0DBFS/UqS+GmlhIIQPsiABYYTF0sv1fV
    LwL40cMIrp9stuBCUmJ6ZcKrfOQZQ3sSUtWDAJFF6Xf0PDfHAxYkFTi6moSULeK+iIXjeY
    I7VJwWeoaaryf5HUdR8LucTvMca4p8A9y7eNJOarplrgWSV10Ck5bthnYEa6Uc1QhV9S6F
    TNkdv6CfJKHaHRSC8XEY5xUDvK7BlcHWLj+Iily83GSOxJjMSvO/AQu/GV6EyzRgFkSpFV
    v3qO41CNJav60tiB1DuqD1cPSWfaZ8w9eKQe+9dBegVXrKliBVQ8vtEBGTHkDsCT307+wH
    szAZRoA+4I2j3Nu2xKBOVlgKSuXGLQ0/B02or3nF+y7APUZVDyw7Eapeo8Xp1H62RvbGY7
    2YQAEHjsCLcXzIzvtyVg05L/wRzAfY9ZWFWY7LBW3qrdDNMEf4gVeB4pwxBw
X-ME-Proxy: <xmx:nNIYa2hUZsq0hIRe__YwkmV4OoyFMBe8PKRVg61HH5inR5ce76vUOA>
    <xmx:nNIYayjzWcD1Zh3hENlFPkoP_FU5yKSyM7dVW4yz_RLZdJBhZATOlQ>
    <xmx:nNIYa0iiQxXBI5BwOf9jB0DAnnIxABIL8cqHUYgipmcqdySbT5SwxQ>
    <xmx:nNIYa6KFDhFW0dQtkipvx2HaoZWeCOhzUsEjkpRy2n4hbtSk-8LEdg>
    <xmx:nNIYa7rtaFqjhPglcmtFe5toGnOxJZBBynSXu4GSnpqe9cP4fgA7O7BH>
Feedback-ID: ib2794684:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 23:01:32 -0500 (EST)
From: Michael Greenberg <michael@greenberg.science>
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] namei: don't count symlinks twice when a lookup restarts
In-Reply-To: <87o6be5hux.fsf@hippogriff>
References: <87zeuz5o4j.fsf@hippogriff> <20261124031649.GW989762@ZenIV>
 <20261124035245.GX989762@ZenIV> <87o6be5hux.fsf@hippogriff>
Date: Tue, 08 Dec 2026 23:01:32 -0500
Message-ID: <87pkvbf6g3.fsf@hippogriff>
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

On 2026-11-24 at 11:12:06 AM, Michael Greenberg wrote:

> Would you like a v2 with these comments added? Alternatively, I'd be
> happy to send a patch with your -1 approach (and similar comments in
> __set_nameidata() and restore_nameidata()).

I wanted to ping on this; please let me know which variant you might
prefer, and I'll send a v2. It'd be nice to get the fix into a 7.4-rc,
since the patch is tagged for stable.

Michael
