Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104326;
	b=FBJOGkIQUJtsazAdJcAyNlvdYgqZZe4g1Oq+Hqsurj30nc0gBLzT91/HXqBlJMz4Sdlm
	 38I5em9iIzOgHVJ7IDAx6Csvowgi1DzL2sRt8v+0aXKp4yAn7bV/DNbggrD5jgVw9I48s
	 b7kw2QxnMVKIoaf1xFS6GrupNh92lonbJ5XWDrWmf5KM9GH5QHj3DddTJsw8B2bxsZB94
	 ukFTVJLx9L7wKFn1FNAXyKs3muPofkiFO+9b8jZOE1cZnuFWSti2INPetIJ3ib61ngurZ
	 IaVYjakBYghvcp+fSg7UzEqE966znEcVWg9+Ea7vVVHhXStyllI+b3R8o95GGhXaxnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104326;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=UF0PTRUoIWzBIo7WoMRCjD7pqm+08lNCy7yA9+NX2hU=;
	b=qYE80kLbzz7Mh0wNQs6tOlNKRdzyxQmE3SOFDDMXccc9gcmaeGns+NEM1yjbnJhGajHe
	 CGTPBvR3yhC37ryisnkVDMyKeuzOYRBR70erQvBp/DzNky0METIyjzpen2qdJwAbLg1Wh
	 VI4YGAlH99ub5H4rHWatMfULF3jo+JLbp1cW8aPe9+3GMq1b5sEpZYr29kZ1gPv6ASmoL
	 FQ9ka9+mNnQ7UH+Mf6ByjyExhZayFb5TZ7NuSBc0SRijjIgzZ3TI8QjDepJX/NpGmGuS+
	 I+3fhSd6q4kI7kWZayubo/bfsqSYvt0a0n7b0KrHJqwNvEQ6LnxIpxzXee6Ac4q0Z6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=scrivano.org;
	spf=pass smtp.mailfrom=scrivano.org;
	dkim=pass header.d=scrivano.org header.i=@scrivano.org header.a=rsa-sha256 header.s=fm1 header.b=Z3wOjHdh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="N8dEYMC/";
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAC7606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 09:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=scrivano.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scrivano.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=scrivano.org header.i=@scrivano.org header.a=rsa-sha256 header.s=fm1 header.b=Z3wOjHdh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=N8dEYMC/
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D20EE7A00E5
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 04:25:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 24 Dec 2026 04:25:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=scrivano.org; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1798104324; x=1798190724; bh=UF0PTRUoIW
	zBIo7WoMRCjD7pqm+08lNCy7yA9+NX2hU=; b=Z3wOjHdhkIaRqdMnR74aKM2FyM
	sLVE1ktwCuQgSuGxnum4kgdUtrSVyaS/XgR/t6hshfxiVV2nezSauNdlXTvOpzrD
	hAsTwGoHywHG1jIkFG5Rovt/bfjboZb+AUW1g4D8YrmUZKvnxkV4oWZaHzoC7g5h
	xC1OttF1E7wqJeGHi1+NEU5h0R/oG53R0IFKyWzXiqLwbjPmrzOQWmgwwpkREYeF
	u6pO8fZ5Bl5sGL0XyUtYsIwaVg59Itna4zMYPTEY0cVAaCaLAN5HksRKrCABKVVs
	f8RxTbkR46fMXnqI+8WgvgLezckrgDooKLQEhU1UerdVpST5++nFUFTRQodA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798104324; x=1798190724; bh=UF0PTRUoIWzBIo7WoMRCjD7pqm+08lNCy7y
	A9+NX2hU=; b=N8dEYMC/9RciyC+2iHPMB2dKWXWnN67caJao+P2G24a7RN8Nn2F
	YU35+oqmRPiJMDb1HfqxeSkOOd7yft4+bG8ceQ0YoquD/TFMmRPM+i+k53CVfMhE
	ONo6dgfaqJV29GQVfbwFolEC049+MiYYbSNx/9i9pQHKH/vZDuYSjJS/3CAtM/bc
	3XOaqzkakqfBmKSSZVyCsQbPYCU7Co6NdyNNrjH6CMrSBb1jz281eMfz+S+2fzeu
	jTeQIxY7bvbACb0+W5cUVkGJYRNQuhZxJlfzTDj33zXhFZRJqy4r8sEdfSs1Dnhb
	CThV7V+NfuDAkXXCKnz5hS+oPjKF1AoT7cw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=scrivano.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798104324; d=scrivano.org;
	mf=PGdpdXNlcHBlQHNjcml2YW5vLm9yZz4=;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:fH8eOOMeutblIukfZ3BXnPAwQI3micf6qBXqc9ts3XPkRj+
	mp4IL6rQvm8p+p4D92YQDaHoKvNaD/lGjpq00cA+uRMAzT8eEpZSw0JoRiPQ0LKg
	8c+y9zWm/OJnDEnqMpiZIVV5So1jmcrVYYyb1kLlF2ri5/PJFhZpOOdIxGT/geYX
	VTmW68RLeP03aP7uLWOK3TAMqvgefQ3SVndpQAziU4bCQ/9mGNimJNr3PEh0uu6i
	wSA7zdyl7ZJ9qw8BSYfllup+zEAXbsjeJ/u1LBQHqcKXml9X2b/5vHvs9ooxnMtS
	gRWsC14Wpme7sYXBho823YOLVGExhhbMsLVr+aw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:U4davbGV0EhZxZLLFC1SBdhqRj2vzdLESxBLOSoDe3s=:SDW1NENznFf9ulL4676VVpFSi4ihgJfgQV2uTjHHgUA=;
X-ME-Sender: <xms:BOUsawepUnA3NABVeDvBY1Eh13LDDqCFs9DoXe7buql5rwdhxrjCgg>
    <xme:BOUsa0wiNi7x5TTCKtQd4dX868wuAg8Wvo6nO_1PwEq3jyo0Mp2dW95Kr0DwUGGKC
    ssOApKpN06B544kgMfmZcpoD6zM7gm118S9Xb7y3fe0CViGJhAES60>
X-ME-Received: <xmr:BOUsa1K3Cl0ElsG2yj7Zri1OCP2ANYTN6TWfVR4wlIpcWGqQJV4uPJ3IHg>
X-ME-Proxy-Cause: dmFkZTF0lQt7mwZgU0YkamEX9G7ut7jCRMUhXR8HsjnGzNT3dQCmmL7C4jq7H/CM9cXVOE
    UOCiTrbOH8IKLqM4FL4FQ5zwwvXN2EPqLHyfZ6RvXA2meI2CBAvR+lv6qai7kB5VwyJVBH
    glwYLPJnxYbRTNp166YxWrtvig18KSoN3GPboepKygth1fyftvuEbc48SbhpEuLvRpk15D
    KeYMrM4c3ph5bfU/jDJPhejQW43QhzrIewaUoOANGbEUMHMKSFQARUCY1uZeypehRo6I73
    Ut6ton9RRtPgxrEG+M9R7enfgjxSH5wCxwRSSPkss18pJtX9tAQIqdRGI8EfEhHWkgU5t2
    vc6cgYj5gv3Xxyj6D2Np/iFj1tOXMyMntoKn2ZvWX2YYEiSKWyGmvQXKUI3fPgpe+scJoe
    bGk9p1XBHLHfZiGwFFSWJmM0HOWRXRecyk8KMCH7ViXvA3CEsEzUKxP+ZkY+mI46iCM5WU
    kmaEH603wXK/hKZIEuu1U62hCItx3KYVF3BtsHWjx/f0TWVPqtZhvSchhtuswbcBbSTey/
    fKX5EuuWnKZNLqhHeFwE/H5jCjFWom8syxJJSPkuOOXeEPNr3XYhU/9Sgz2PZtGg4oaS5S
    3mv42kI85b7QO/XbNu8mRwtncirEShKzearbysiW9F+oMWh+lOSbzzOpWZfA
X-ME-Proxy: <xmx:BOUsa2FvaGcKrBYSBmapjC7_t9XwgTbMH3AodtXptNbJEu371sge3A>
    <xmx:BOUsax_CdCiV68rdbUP1VuM0cOpKqP-2eOddCkePtYq-JdvVmh92OA>
    <xmx:BOUsa2I3VAglEVHENLnjrxrCMkn1MWMB8nUSOlMHuXCkA3ctdo-Ltg>
    <xmx:BOUsa_uc_AjCcvAiNyThB1OmUyCDH185kU7SqiM4ehqWyuK_SgsS0g>
    <xmx:BOUsa2dB8iXrUzgaIIsp4fOJvvcOf2BoYdAKaYVr4ffXLqG2C5yecinl>
Feedback-ID: i8e6e4897:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 04:25:23 -0500 (EST)
From: Giuseppe Scrivano <giuseppe@scrivano.org>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,  Alexander Viro
 <viro@zeniv.linux.org.uk>,  Jan Kara <jack@suse.cz>,  Josef Bacik
 <josef@toxicpanda.com>,  Jeff Layton <jlayton@kernel.org>,
  stable@kernel.org, regressions@list.linux.dev
Subject: [REGRESSION] Re:[PATCH 2/4] nsfs: tighten permission checks for
 handle opening
In-Reply-To: <20260226-work-visibility-fixes-v1-2-d2c2853313bd@kernel.org>
References: <20260226-work-visibility-fixes-v1-0-d2c2853313bd@kernel.org>
	<20260226-work-visibility-fixes-v1-2-d2c2853313bd@kernel.org>
Date: Thu, 24 Dec 2026 10:25:21 +0100
Message-ID: <874ic3t4hq.fsf_-_@scrivano.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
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

Christian Brauner <brauner@kernel.org> writes:

> Even privileged services should not necessarily be able to see other
> privileged service's namespaces so they can't leak information to each
> other. Use may_see_all_namespaces() helper that centralizes this policy
> until the nstree adapts.
>
> Fixes: 5222470b2fbb ("nsfs: support file handles")
> Cc: stable@kernel.org # v6.18+
> Signed-off-by: Christian Brauner <brauner@kernel.org>
> ---
>  fs/nsfs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/nsfs.c b/fs/nsfs.c
> index be36c10c38cf..c215878d55e8 100644
> --- a/fs/nsfs.c
> +++ b/fs/nsfs.c
> @@ -627,7 +627,7 @@ static struct dentry *nsfs_fh_to_dentry(struct super_block *sb, struct fid *fh,
>  		return ERR_PTR(-EOPNOTSUPP);
>  	}
>  
> -	if (owning_ns && !ns_capable(owning_ns, CAP_SYS_ADMIN)) {
> +	if (owning_ns && !may_see_all_namespaces()) {
>  		ns->ops->put(ns);
>  		return ERR_PTR(-EPERM);
>  	}

Sorry for coming back to this so late.

Opening namespaces by handle is useful for us, and this change broke a
new feature added to rootless podman to run without a pause process to
join an existing user+mount namespace.  It went unnoticed until now
because the mode is opt-in and took some time to get into a release.

Could the previous check be kept for namespaces not owned by
init_user_ns?

Thanks,
Giuseppe
