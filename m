Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130945;
	b=Wb1rs3nFDGAKdjRuSaTFLyx7W8+7PJcpqHHXWC9Xr2zr2Y+uwD/sTv6Q/XCu/eqJvuvP
	 HhkpXDLidkgu/sbA6HBf/j4BHZSoj9PTcz9UaPSpqatv77GSsDg93BqYYaclmDAg6WRwF
	 AcywWbwTUrymgcwmCYlMLhwGycFsLOm5KsTCzzPcyCGBePVhEgUDblXOfmlE/9xdUTlsM
	 ht9QDwGYh1rMwhrYQ/8U2nmBEmzK358pvB+S5AM8lPAVhWYICK3keONwb+h6ZCe6sAgD7
	 sGHNIhyzVHuxQAEB0JiDupNB118EHsaYQa1h4q5uEKBXj+NeRf7LJW60Oveg2pLEhsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Llj4acfXZHZMmDkixnim323Bej6+8YiFMRJzXbaLHpM=;
	b=N7Lz0ZB9q7FQ9mhyFfGfNbQ4FAltzIe7Ruznu8KqWNw9QzuLAwLonTN2kdCPIhNSgtIw
	 v11Q/JaeJ3++M968xqlpf7eeXfRsAgm38N+RSimjIBdHPgvOfL0GLLi7N/3KMNjXfdUnq
	 PugMotSwSzSjcqAbT0mvs5gX1W0xp16BCSz21WxlQb1MBWSm91h0ZEH+jF8LJ5IuIo9oA
	 gq8wY0jvwigUlbPmUZDWri2WJCExW/mIExErt4jUQSdjvNpsJSfNdxJ+ZyPEozksYN6wq
	 jrkgOMNr4o2uW7LLVGJGrn7XskO1C47na5Xoulz5lJxlyUC3psdJ0HeA5/zzKeEhDGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=omnibond.com;
	spf=pass smtp.mailfrom=omnibond.com;
	dkim=pass header.d=omnibond.com header.i=@omnibond.com header.a=rsa-sha256 header.s=google header.b=bGyAbcTb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315E9606A325
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 13:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315E9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omnibond.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omnibond.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=omnibond.com header.i=@omnibond.com header.a=rsa-sha256 header.s=google header.b=bGyAbcTb
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0464dd6b6so71557825ad.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 05:15:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130944; cv=none;
        d=google.com; s=arc-20260327;
        b=NsM75jdX4FFTd4p7yovVEYSAIoxMFMkJqf21Dd39TG/QyqvshT5VxZiI6NKrd5r4W1
         iHNfU2o6oD0xCFmYhhtkXUoIV28gfeSEn3PDgfpSfV0IbhBca6Qhi2IRXapxwYIEfXfb
         qKcNtRuEVuJqMOdpvz7QsWgPmTNXyrwNvtm73U/wWcsHfog0jaiaLOuZH/ia2ZBaGxmz
         5dFkADx4YygyTJIU7Lc2hHCIQJ+sCvOhkknYcnKeC7r+7OdutoDqsMoP1RagPx9J+Ja5
         vK2VhnsZNCramAwU3IS4IApB/LoJnP7j04wK6x85HdkfstN2Pi1vm7ffzW/x7RnrHbir
         HkHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Llj4acfXZHZMmDkixnim323Bej6+8YiFMRJzXbaLHpM=;
        fh=Ay74WOkxgfDcxeK//kSNcnjN6QwzOTZsGKYUuEDc8UA=;
        b=EtFsmif9t4p5i+sOJSZC/Cou6n44eZE8ZaFXMSnGgt8ldUAHjHhMDwP4Dzh4/5wo/6
         SOp9Sx4viskr0VUzSYOYCOD2pcoVP9KDyt3BoZ26uDhJ6mMXOF4GhVTS1FJiwaqoVwTY
         OpnvfMudXhoQFIoYrFFUnraFoH79Nw5kXcg8anLyBlif9op2o2+fTL1XnWSZSJSk/0O5
         FH2VCdS4pXhVPkgT8NiZ4vhMF5/gHNPlWuHpHkJDKP+mPkmcSjMzdOSOHSAP7DUQbCpb
         YNduVkVgq9I6tUIXheT/7pElQL4+p5VRnuDAHblpSn37+An7BPg/ZspAH0qIQndIrhWg
         5k8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=omnibond.com; s=google; t=1796130944; x=1796735744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Llj4acfXZHZMmDkixnim323Bej6+8YiFMRJzXbaLHpM=;
        b=bGyAbcTb5ubx7NyuySTBx4rkYWZbNUiCWTXmkaSW/YXpZKrXAUD+uy+K+f9sPD0QfG
         d/mD9ecM1fDJWrgbl8ndWnvaYeWqJIpW+79pl59cgzhCGA5G4tM+v/2GuAucx0euOmsL
         fsK4y4FM05JYUTN5qbRBOW+mWodLSQRWOtRZM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130944; x=1796735744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Llj4acfXZHZMmDkixnim323Bej6+8YiFMRJzXbaLHpM=;
        b=oip3r1LaldYqzv5PjaSJoX2B5hD8smkIiriiahQjLpPY2SWgc9JxnBHK+brNXOFIy2
         9NcBLaFS3q3NSReTM3Gzrp9KnWvY4e+zJYnKYc8Bjb9BsyzzOck6KJwoVZVXSMQHXKku
         YW6BGnpWKCrkf9/ZAakLjOPrOE6HBkUok49V1posq0yXWQRXHrTLNTXn2oXavI+e1MQT
         yqzIvykWGJXx3ZEeUOEAGMyj/JGDzxi5XJNLxYHmxL3sqg/FJ/D/WpQsXYr9Tag/BLw1
         T3TrgHBO40JwcF3pT393tM1jwJyL3D7ue4M9yVI414tdk1BaQWjOKY8bu1quU6n8H64h
         1o5g==
X-Gm-Message-State: APuU4Z84s/MTlh7HWyGuHsUu3t2KzCa/q8JJowl4jV3TSHDsUtJh4Xy2
	FXqi04J1R2GBOvhbK9epdQ/ljj2GOygTrPZVjjopOswPdfiK4N8Jz3zVftyu1T5WpJKtCkCNGW3
	/pNh526JlZULVyN/K/yhh9NyI0w5rE5AynDYMRb2h
X-Gm-Gg: AZFdTZeHDIUS1cUBg2rJNd7JI8q/MBYh/Z91z66OE0r+OVE8RjNlms6e35J45fQSyQE
	pX8Qq9GPTtujm+2NxMSoeVw8wJzmC6HfswGX9S7QBOH7y6KR1vUwSMvSWTcWyCVndv6nKANHeIS
	xlHwNplOs5ZAZwRH0KwQtGL5Abocdot+czETUmmyJxCuLMl2RhLK9EWdzJYi7K0TrRXiOFmQDti
	J8u5EEI/au7DWTEWi7IltfdkrTdunnjvxVbjbNo3eKkS2r4/DCuTBn0VQTAMfVXExMlqwm6C/CO
	y8bMW1y2ZGnFApNiZxTSRbJrNJJD/gJUPN+eOKpEsDf6Wz6icuKUmrYIHcnuKCBsdSYvQ1zN4Dy
	55MkV2TFPqXbiQDRx6EL+YjREkzP6RJhRR8YnpdEEgfwEGGjM
X-Received: by 2002:a17:902:d2c6:b0:2ef:f312:b842 with SMTP id
 d9443c01a7336-2f03f1b426emr381962955ad.46.1796130943583; Tue, 01 Dec 2026
 05:15:43 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123085601.21199-1-jack@suse.cz> <20261123090040.19006-16-jack@suse.cz>
In-Reply-To: <20261123090040.19006-16-jack@suse.cz>
From: Mike Marshall <hubcap@omnibond.com>
Date: Tue, 1 Dec 2026 08:15:32 -0500
X-Gm-Features: Aa3M54rRMcpe8rcDCgTk4ZTqMwzBjRh1IFoioEl9-BBDrbHkysPUhJXm7FNG19Y
Message-ID: <CAOg9mSTYL2F044ONUfy1Rszr4V6O5BU=qqH8jbaE6MsA3pYVkQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/13] orangefs: Check PAGECACHE_TAG_DIRTY instead of
 I_DIRTY_PAGES inode state
To: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel <linux-fsdevel@vger.kernel.org>, Mike Marshall <hubcap@omnibond.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I added this to yesterday's xfstests run - no problems...

-Mike

On Mon, Nov 23, 2026 at 4:00=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> PAGECACHE_TAG_DIRTY is the authoritative source of dirty folios present
> in the mapping. Use that instead of looking at I_DIRTY_PAGES inode state
> which can get stale for example when folios are written directly with
> filemap_fdatawrite(), which is how orangefs_flush() and orangefs_fsync()
> write the mapping. So a getattr keeps serving the cached inode after the =
folios are clean.
>
> The dirty tag alone is not enough. folio_start_writeback() clears it
> and sets PAGECACHE_TAG_WRITEBACK before wait_for_direct_io() sends the
> write. OrangeFS writepages does not return until that call finishes, so
> I_DIRTY_PAGES still covers the round trip today. A getattr that looks
> only at the dirty tag stores the server's old size while the write is
> in flight. orangefs_writepage_locked() then reads that size and shortens
> the write.
>
> Hold the cached attributes while either tag is set.
>
> Signed-off-by: Jan Kara <jack@suse.cz>
> ---
>  fs/orangefs/orangefs-utils.c | 20 +++++++++++++++++---
>  1 file changed, 17 insertions(+), 3 deletions(-)
>
> diff --git a/fs/orangefs/orangefs-utils.c b/fs/orangefs/orangefs-utils.c
> index 9ab1119ebd28..241b10858b31 100644
> --- a/fs/orangefs/orangefs-utils.c
> +++ b/fs/orangefs/orangefs-utils.c
> @@ -233,6 +233,20 @@ static int orangefs_inode_is_stale(struct inode *ino=
de,
>         return 0;
>  }
>
> +/*
> + * Dirty and writeback tags, not I_DIRTY_PAGES. filemap_fdatawrite()
> + * leaves that flag set after the folios are clean. folio_start_writebac=
k()
> + * clears the dirty tag before wait_for_direct_io() returns, so the
> + * writeback tag is what covers the server write.
> + */
> +static bool orangefs_writeback_pending(struct inode *inode)
> +{
> +       struct address_space *mapping =3D inode->i_mapping;
> +
> +       return mapping_tagged(mapping, PAGECACHE_TAG_DIRTY) ||
> +               mapping_tagged(mapping, PAGECACHE_TAG_WRITEBACK);
> +}
> +
>  int orangefs_inode_getattr(struct inode *inode, int flags)
>  {
>         struct orangefs_inode_s *orangefs_inode =3D ORANGEFS_I(inode);
> @@ -247,7 +261,7 @@ int orangefs_inode_getattr(struct inode *inode, int f=
lags)
>         spin_lock(&inode->i_lock);
>         /* Must have all the attributes in the mask and be within cache t=
ime. */
>         if ((!flags && time_before(jiffies, orangefs_inode->getattr_time)=
) ||
> -           orangefs_inode->attr_valid || inode_state_read(inode) & I_DIR=
TY_PAGES) {
> +           orangefs_inode->attr_valid || orangefs_writeback_pending(inod=
e)) {
>                 if (orangefs_inode->attr_valid) {
>                         spin_unlock(&inode->i_lock);
>                         write_inode_now(inode, 1);
> @@ -281,13 +295,13 @@ int orangefs_inode_getattr(struct inode *inode, int=
 flags)
>         spin_lock(&inode->i_lock);
>         /* Must have all the attributes in the mask and be within cache t=
ime. */
>         if ((!flags && time_before(jiffies, orangefs_inode->getattr_time)=
) ||
> -           orangefs_inode->attr_valid || inode_state_read(inode) & I_DIR=
TY_PAGES) {
> +           orangefs_inode->attr_valid || orangefs_writeback_pending(inod=
e)) {
>                 if (orangefs_inode->attr_valid) {
>                         spin_unlock(&inode->i_lock);
>                         write_inode_now(inode, 1);
>                         goto again2;
>                 }
> -               if (inode_state_read(inode) & I_DIRTY_PAGES) {
> +               if (orangefs_writeback_pending(inode)) {
>                         ret =3D 0;
>                         goto out_unlock;
>                 }
> --
> 2.53.0
>
