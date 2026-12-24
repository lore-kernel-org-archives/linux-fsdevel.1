Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105785;
	b=rnP4gdPw7KGiHOsUfAg102AGj47ky73RG0MsFQfLwOI1KlMie8C+0bUVW351290bMokQ
	 IhRKZc1q9+zg2CCjoa3kX65KsRs/iVM7OoDPlBahuxhe6zMm6piV38IyfTNYqWLetr1tL
	 j6Pzt7tDM+52+W3i1RECtWviGEWxe2FweHnD2Ck/TO0cBS72KRieQBud5nkKq48sSsahV
	 PN36Ebga5L/Xe1Kf1lWo2FcIPI/x3gZryo2hEjcx9xjZXTyJmN3sciIAre5w7UcLXfIUw
	 FU6MjiIX2T70NFhW2rJpPy2XrVRzZoSEZca+j5e02uwCNW25+WQam/ookNUat8GxRpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105785;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=YH1/IFXmIKmJdM3GqayDJ/R/GcLrpwdpbPva4B6tClE=;
	b=dX3KfIcMMuXJWhDOKa1VhJgi9BEuyuzJ69v9QzlDMi+jG4aPeowSAyNARQ6fL7b44Ehr
	 5znbf4DLccePp+D+g0G6G1iu9b29VcioRxZPxbBOWKOPnXKOcqdjqKCcvzqjdp/tRUujl
	 B4i4I9j6rXX2Nn7kegkL04uwQwd20XEfj2lXxiUEuzUoa6+cgtRxvSv07+NZ1rAjo1qNm
	 jhfnai7UPJ4lv/xMA6pA2xdebYRUhNTbJYqu18vJZlcAJ3DgVI2bsqjWjLN0hjSMVSqTH
	 9MfQrIhWAxumSsPNTZX7AqIv62Mavq2/3NLGszet232Ipp7fXVzi3S0qWpSwXH242Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=scrivano.org;
	spf=pass smtp.mailfrom=scrivano.org;
	dkim=pass header.d=scrivano.org header.i=@scrivano.org header.a=rsa-sha256 header.s=fm1 header.b=YmXwsZVD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KT+kdauy;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC427606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 09:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC427606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=scrivano.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scrivano.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=scrivano.org header.i=@scrivano.org header.a=rsa-sha256 header.s=fm1 header.b=YmXwsZVD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KT+kdauy
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id EF2467A00E5
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 04:49:43 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Thu, 24 Dec 2026 04:49:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=scrivano.org; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1798105783; x=1798192183; bh=YH1/IFXmIK
	mJdM3GqayDJ/R/GcLrpwdpbPva4B6tClE=; b=YmXwsZVDXwlpsQ8gEjHuJtIT/a
	i3fCeC6cHDzKkx5u1zq6/xoHTTwc5aTXGnS3yy0ExdpQrcooeMmH4Z8zKjuS6nKq
	kW66JDFsd7hCkpE0Pd0WwcA8eP3GR33wSbpKTdGnMFsrSf9zGjfA8J7jLZGKjFC3
	WOnGD1F3sTn1tqxw3oWY37Nf42StOyibAmPi1SAWr6PYBLsmSRQKczMKpEv/Ggsx
	F1l1LJcg/RNKhMk6uXHmoRhcamRDmgGkdjJgx8yccm74+Hm4mO+TEaJjdqNPDhEr
	O01ctePzEto7C2K5WNGNvSzKoDH6ugPUf1m2fTC8ddj1+6AcBsbe2oZXz/zg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798105783; x=1798192183; bh=YH1/IFXmIKmJdM3GqayDJ/R/GcLrpwdpbPv
	a4B6tClE=; b=KT+kdauysrxXgqVgQ3UNgrl+4F8Zzh1V4B+kOjjZ+anvov7X4to
	5KbphCEIBky548tIXTyY1B4t070VfrQqjo5NsVrYoEPJifC/MPb83yFMoETC3IY9
	KBS+8BVpV6vRnylHSzDsAjEDwgN2iFEPO7s24j0FUdw+XD58cQ0axLDqSzs+DPkY
	KCw/Wz6FPyhFkaXOxuOBpKRZ7r1jS9m7/Ti+ZgB0XFipvVVpZg7pTrCPitb9WIBP
	B/HTh2q5Fk3M7Yu7q8RkQ9yArLt9t6mCH5iMBN1MjHTJREcSVb7uZgiT0F+R5DG7
	8JtjaVNDiWTf49uJnb50KYQuGHXhio2xIsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=scrivano.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798105783; d=scrivano.org;
	mf=PGdpdXNlcHBlQHNjcml2YW5vLm9yZz4=;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:X/fi+dNkFdxu/Lk/RLvfs9i7SPOSJ34Aq3vubraP9bTDVZ3
	ovxZx+647ymLB+5OUnAehCMG2OcxtcX7TkGEZ1+OMHvF2bAnUR0yxBAfsZgJHTnx
	4PpIXlJifYCbUVxVKgeBorPcOkk+dxG418hTi4hvj5fZwK4zK4DQYwYg98DGHvlE
	jrXPCTL4ORKWr85YiV3+vjVVVX8/pdjqx2TPA1xk+mBnxVdtXfHZXpjZVXeowGYc
	XJRVNVytHcl4l96vvFQtLiS2Dmdzo4v0FEj6gOqxkXyoDL13wUxSUIMKtX9/V8No
	sqVkkGr186A4vzrrSawhg473LZmyq091qizG5ag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:EzmI7NP0TDWNEtvJBdZzTJ+mQI/mdglraxMeaURIn+Q=:aeYfZ2gopbjdc9YkO/4v4lE5HvsTSnotFgvlZKO+umw=;
X-ME-Sender: <xms:t-osa1IQAzl55vth5Esec-1PEskgeOyIj_2nro1qeJQY5aENf-hi4g>
    <xme:t-osazt_Q2FWoNKaugiR8WhIKLexEGNwk4SgXN6GZA1xRczbymLCGi6xbExQDu0Qd
    RLXkf6GHBhn0AaqDfevHbm_u_tztbI2jFuHXNUxMumqmacfhsRgs04>
X-ME-Received: <xmr:t-osaxUDjgkQfcB8LWWPIZxh-hNJNsjL64-QP9ynInt_pfsqUAXStehiAQ>
X-ME-Proxy-Cause: dmFkZTErsSj3CYcgYng0XiNlOhoP7caf/wgUkJ09gT6qrNkomL2feddEX7ic0Y5llOJrcc
    xEgknwySRIikUS3vov/WI+tJy4l5UPCYyeSP8ETey0fx7kg6Y8eAMGmx3Q48ZY6Olwr3WR
    bNl+EvukRQhyrnqx/vR7aCsSeA2dZzmoGs7Tn9OZ/B+N+GDoAYdEnnrKhSB8+BJxSATg2R
    G1U9LV4ejU0LK2kl5PO3U1HpBJ+4/Zj5OdfTFlN2R8LWtzdgVkbn+qA5MKj9hKDhDi69rN
    kkiDdLuK1Equ0Z5DzlGMCFLZVbS42bzJXUGLRjWwvIOqFfvs6jS1+GZsa0UncZ8iKIYpA/
    iAcR5GEgPiSxNpSw9sM4M7k2PkN7B1tlUVdYIt2ejL8EUgt7BapI9sUdr3EzjA0rqJTMFA
    AC3RZW2gy/m0AfMU7LVyWXjWbdi46SWVTEDTkyuv4202W1xf+70EA5LZbt4mad1Bm/1q4Y
    zg7V/YAavrHGPic0Ii9bePYb1XoNC6/yZf0PMvOQsh0fXRZBfG9l/7B8SNq9IxntZ5F18Z
    bXZyUsSNDtVJcdBl0pt2yLdW21TXbmIIhdcfVxohlDSG6QLsuH1E8NTe6ka9hhjv8vfbmK
    HbcTe5HmtMlMMkfF+MohanktNDvhuhvRr+T7zY16HSao8q1QF9Q7xnaDxdTg
X-ME-Proxy: <xmx:t-osa2jjJMOPOuMpouzyWOQcJDdI8oaPylQy9d9xHGkX5vI1XO9uMA>
    <xmx:t-osaxpzZJDYnTu-MTIYL6RE8O-NHQgkC3K9S45wMj24UKVwtyjMsA>
    <xmx:t-osa0EUyHOxGQv4pjdISQLs5a4szQLo-FUk1tWqFm9ICE9aP6w--w>
    <xmx:t-osa-4BVuHUpXY4s61-HDAWTg-DQG0L8NrGk4Orxuv49KhVEEs5eg>
    <xmx:t-osa5L7iyx4-bVqv1pIOzSW-y3X9GqsnUHXS9TVbGeSpGPEjFTUysjr>
Feedback-ID: i8e6e4897:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 04:49:42 -0500 (EST)
From: Giuseppe Scrivano <giuseppe@scrivano.org>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,  Alexander Viro
 <viro@zeniv.linux.org.uk>,  Jan Kara <jack@suse.cz>,  Josef Bacik
 <josef@toxicpanda.com>,  Jeff Layton <jlayton@kernel.org>,
  stable@kernel.org,  regressions@lists.linux.dev
Subject: Re: [REGRESSION] Re:[PATCH 2/4] nsfs: tighten permission checks for
 handle opening
In-Reply-To: <874ic3t4hq.fsf_-_@scrivano.org>
References: <20260226-work-visibility-fixes-v1-0-d2c2853313bd@kernel.org>
	<20260226-work-visibility-fixes-v1-2-d2c2853313bd@kernel.org>
	<874ic3t4hq.fsf_-_@scrivano.org>
Date: Thu, 24 Dec 2026 10:49:41 +0100
Message-ID: <87o6abrosq.fsf@scrivano.org>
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

sorry for the extra message, got the regressions address wrong before
and didn't add the tag.

#regzbot introduced: d2324a9317f0 ^


Giuseppe Scrivano <giuseppe@scrivano.org> writes:

> Christian Brauner <brauner@kernel.org> writes:
>
>> Even privileged services should not necessarily be able to see other
>> privileged service's namespaces so they can't leak information to each
>> other. Use may_see_all_namespaces() helper that centralizes this policy
>> until the nstree adapts.
>>
>> Fixes: 5222470b2fbb ("nsfs: support file handles")
>> Cc: stable@kernel.org # v6.18+
>> Signed-off-by: Christian Brauner <brauner@kernel.org>
>> ---
>>  fs/nsfs.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/fs/nsfs.c b/fs/nsfs.c
>> index be36c10c38cf..c215878d55e8 100644
>> --- a/fs/nsfs.c
>> +++ b/fs/nsfs.c
>> @@ -627,7 +627,7 @@ static struct dentry *nsfs_fh_to_dentry(struct super_block *sb, struct fid *fh,
>>  		return ERR_PTR(-EOPNOTSUPP);
>>  	}
>>  
>> -	if (owning_ns && !ns_capable(owning_ns, CAP_SYS_ADMIN)) {
>> +	if (owning_ns && !may_see_all_namespaces()) {
>>  		ns->ops->put(ns);
>>  		return ERR_PTR(-EPERM);
>>  	}
>
> Sorry for coming back to this so late.
>
> Opening namespaces by handle is useful for us, and this change broke a
> new feature added to rootless podman to run without a pause process to
> join an existing user+mount namespace.  It went unnoticed until now
> because the mode is opt-in and took some time to get into a release.
>
> Could the previous check be kept for namespaces not owned by
> init_user_ns?
>
> Thanks,
> Giuseppe
