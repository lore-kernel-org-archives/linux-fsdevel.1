Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765833;
	b=XSxnmsPpFh7PQGbBHKG6yRVO++BUiWDJQr41JAQz1XP5sBsftRCBnrRjvXDlF5ajVQkU
	 XPStavGB2BPhP81uiHV8dB0HuXZNYXVRxHAjJUVAVcbcrR+vg+MadzpbIzbVvi4NI8DdZ
	 1H8U+d/BVo5glw7sT5bh95u2rvGqxqdHDiDwCnt3bWHEaLCEXKjYmHmezGkS8686TTot2
	 T64Mvq2vrZFvuY0IhUTLBJRRnqGA68+1MRHihrfrqCkl6fYNAYN/RlRtKjZQajHpHcdva
	 xi/n2fJBe4Km9riWgCXya9I01UBb5d3JAzVDmgBhKkTKNg3ppe2JTE2EXAH/R9pjb0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
	b=xPWobQ0B3xmYHe0xv5xeFhWK8gyHrtYXy3VhPQ+f1aPXiijJvY+N8FEIBQFSsb9G6WEs
	 KlXmVONNRSxakZ9DPIgRzdTH7b+oplOzczM35IKRhONo/oaqiok8d0zHmG0C9TE4xexbS
	 dQIJ3d1IMAK8Pbpgyuw7BuU53GXRO/EFigwUxPckZj6Wf7GgQt3uNRYTbzFvOexhIyUC9
	 YtGbw+CFSUjI1SZEc02sZJJnr3eO1MydJiVrRKk7rTLmssifTfjW1HL7Yhw4jVUW/bgjG
	 tvUIqk/M9GddoQbykgifOK0MKfqQBN7eVG6pji/43cqj6CebXEqsgNxwdLENPlmuuaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="IyPLt/Xk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DB6606A338
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DB6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IyPLt/Xk
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso2044125ad.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 13:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765832; cv=none;
        d=google.com; s=arc-20260327;
        b=ovqZzjQ2ZGaqfQi7YUXtCor1MzMYRAHgNSsHylAcb7c6Y1dRsyydmQYb0J37Y7MrgA
         DB7VulN4sDTwWBwJ8MiStn3bQWjblzE0Z1386GYvtNZKv32htZ5iMSrKqiNc1nGGe32/
         AlLny4DJvb3PEFw8h/vH9Cl9C3TSwWwkPpERNbQZ9Ivd40H0tMp3T0FYMat2BpeY0jBG
         uwBVsLx3FHUUHNz8FUwXffwYvI0Dnt8bAIVvGS0UFjeoDS05InmmTYEV1qhlPeGtRqg1
         WBUDDJRkuvnkvomZHy2ZHfEkPtWnRcNuib9Zi97CACY4fsrwnZ3QjBVn8ehhPoUFlOwQ
         GEsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        fh=Ej0CDAypNgeOQTHYEifMwBil8sDp//HCx4rJUDkyaG4=;
        b=sidcjrWvkQtSa/mFVrVrz4dU+7/Yu6ekVPxrZRi+SM1MPiqBjY1iX3JtwYtxJwokEo
         G7UCh3mIvlrJXDfpMA2fYlH52xNAxP6nmpM/GiqQxB886wboftGZTd6oRso4IB4P5ZZY
         iRjotX3+JJr5K8v6e2QnOTFFcr/oLkrWsFlEhjtFDKV/sGZ6+o+Zsra8V1CHpssrNdts
         /uo9q9KUsG1ilz5iPqhjWI6P/bnPhm0k/2n1I/j77dC4eMe4QbJfyl7sbf/ENu2qfpU6
         X42m0F8iygoiZFCv+BXVQy39qIlF8k40XSZJ+4mWIygElY20SLTe7k0+ilHgjjoPxYCc
         cqsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765832; x=1797370632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=IyPLt/XkbFncc3z5CqaiXhMaoLvcXYfSaeJ+5FwLNgP1bHOMA/hSndNmNax9RYzl/t
         IvTf1x37vV5tnpfTuCHKzY7AilyS+4ymUp4pTiLmGFFOWNIzNGX8ENnio6p9f6OInsKi
         jdHGc5OJ6ShJe1+vQhB5DdQ9hiLtuKc6Ui7KEKcPMh8k4slVeNrzvobKkPr0ix9B9Y/y
         mUlyMXnnAmoe6qFrxon7a5Av4j1bCBIbNZw+5DTMbIdrDtvFeWyM3WVsxwWRJ7b2TgAX
         YvtEqkcyxhLPZtklb/TzFkYR4KJ9FZjxHk7OFFCj15dj0LsR5RARK8oOiO2OudynQADO
         BtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765832; x=1797370632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=Iwed/phUUD45n7dyLsgqE0yFm9TJnt8lX5cx6sEsUYmkl6vUWtE+RUke3ga4izsLSq
         DFCWPBkjCsRsDVSPMgigVIcs2mRqgxsGOzYttl1Nq5DbbDMgx7XGFFrrlQ3I8liSOKuI
         kSRZxhH+gPKNeWSDflGRkrIFDp4VLqSZQy48dkjSf5QnewSJviaWPn8WvzrRIyG48ZYK
         65UlY9s49V1zIgFB/TxFVEdcDL7jjQrVMYOurgkNb5kL22J5HDo3NcNZlbbyYKyGBBn4
         LZcRemaDbL39OJgpb6Mdxuv3Amv+X75c+ub28wP1u9treWfSkWt3hbNpK9v5PZ+5QmiB
         mXyw==
X-Forwarded-Encrypted: i=1; AL+hErELEKEdyLUO7Jv1g9/SBDdgNLVCKi4ycjgvx5m/9rUPLhhbl8jTjtj6R7jptw+69Gx5bViX8KelZJMVfQjN@vger.kernel.org
X-Gm-Message-State: AB4q+uHIhWfQQCFXivxUe3v0leBr/k/cwbR3d5dY9fHcCKvYxYa+I7Zq
	48/YO2SpFjTjI247MW3IYC7WuVtaUCg2vMRRG2FWJkxioXAcORe41nMUjzVp4AeeN7da2qj7xn0
	XTK0cAW+kEcTlOr1/8uqwXb3pNAoq0RoQbOSEqNTA
X-Gm-Gg: AZFdTZdr19DQnEH5FSkJWq82t3GdRZ59J8YXoZzXVq/L1FcXUARcPahdaB4c08O5ZPO
	HYCFBjCvUpjzPTMttepdksIANOJc/JqP3eE6aZVxxSMT09IiFvAhfhBY059pj3P9yChRi8d3XuG
	/+/WR/aenxIUcmMGQiFzRP5TMDb7taa0nOroHsF5jAn2LZrkV9PQ02Np3ZD8G90I4Sqo8y+hdb6
	J2MuyeQo4vUMVAl+8BXGqB3oj3mUAV5t/36+N9T0uMolSDt6MjPX9sjdd1K3B6YJibB4OBDt7m4
	Coc8sfKzqD1AW8CAsZ+GnVs7bkedt6TNH1azLFAVvGD4syoFJ03n71AzFjSkRE/wV4TXY0//Lo4
	5bgWj7Z7kSE806pg1bd9+zwAnWbiryAxeyPMYmmz+ifx53RsymoTc1P0vShg+PpWIuMdl
X-Received: by 2002:a17:902:f291:b0:2f3:ff8d:10fa with SMTP id
 d9443c01a7336-2f42c58b877mr3098845ad.36.1796765832386; Tue, 08 Dec 2026
 13:37:12 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com> <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
In-Reply-To: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:37:00 -0500
X-Gm-Features: Aa3M54oQWLI2kT0fA5VcihjQJeV0x059coQjZHZFc4LAXIQBXjbZ8lO2rGtbJwo
Message-ID: <CAHC9VhQYLnBMFKHxnc29sOuMXbujCHX=v4UXx3nF0nB9iiT3Yw@mail.gmail.com>
Subject: Re: [PATCH v7 11/20] digest_cache: Populate the digest cache from a
 digest list
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org, 
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com, 
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, 
	selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, 
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com, 
	linux-integrity@vger.kernel.org, pbrobinson@gmail.com, zbyszek@in.waw.pl, 
	hch@lst.de, mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com, 
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com, 
	lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net, 
	Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:01=E2=80=AFAM Roberto Sassu
<roberto.sassu@huaweicloud.com> wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
>
> Introduce digest_cache_populate() to populate the digest cache from a
> digest list. Call it from digest_cache_init() if the inode is a regular
> file.
>
> It opens the file, adds a file/digest_cache pair to the digest_cache_file=
s
> xarray, so that digest_cache_from_file() can retrieve the digest cache fr=
om
> the file, and schedules a work to read the content (with new file type
> READING_DIGEST_LIST, so that it can be mapped to a new hook in IMA; for n=
ow
> handle it in SELinux and IPE). Scheduling a work solves the problem of
> kernel_read_file() returning -EINTR.
>
> Once the work is done, this function removes the file/digest cache pair
> from the xarray, calls digest_cache_strip_modsig() to strip a module-styl=
e
> appended signature, if present, and finally calls
> digest_cache_parse_digest_list() to parse the data.
>
> digest_cache_strip_modsig() does not verify the signature, it just preven=
ts
> parsing from failing due to the unexpected data. Data verification alread=
y
> occurred during the kernel_read_file() call.
>
> The -ENOMEM, -ETXTBSY, -EBUSY, -EAGAIN, -EINTR and -ENOKEY errors are
> considered transient and cause the INVALID_CLEAR flag to be set in the
> digest cache, so that dig_owner is replaced at the next
> digest_cache_create() call. The remaining errors are considered permanent
> and cause INVALID_KEEP to be set, so that dig_owner is kept in the inode
> mark and the population is not retried.
>
> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> ---
>  fs/digest_cache/Makefile         |   2 +-
>  fs/digest_cache/internal.h       |  26 ++++++
>  fs/digest_cache/main.c           |  37 +++++++++
>  fs/digest_cache/modsig.c         |  67 ++++++++++++++++
>  fs/digest_cache/populate.c       | 131 +++++++++++++++++++++++++++++++
>  include/linux/kernel_read_file.h |   1 +
>  security/ipe/hooks.c             |   4 +
>  security/selinux/hooks.c         |   4 +-
>  8 files changed, 269 insertions(+), 3 deletions(-)
>  create mode 100644 fs/digest_cache/modsig.c
>  create mode 100644 fs/digest_cache/populate.c

...

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 3f4a6ddee322..f294a47586e9 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -4528,7 +4528,7 @@ static int selinux_kernel_read_file(struct file *fi=
le,
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
>                          "New kernel_read_file_id introduced; update SELi=
nux!");
>
>         switch (id) {
> @@ -4565,7 +4565,7 @@ static int selinux_kernel_load_data(enum kernel_loa=
d_data_id id, bool contents)
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
>                          "New kernel_load_data_id introduced; update SELi=
nux!");
>
>         switch (id) {

Instead of just bumping the BUILD_BUG_ON_MSG() test, we should add a
READING_DIGEST_LIST case to both selinux_kernel_read_file() and
selinux_kernel_load_data().  In both cases the code would be just
three lines, looking something like this:

  case READING_DIGEST_LIST:
    rc =3D selinux_kernel_load_file_file(file, SYSTEM__DIGEST_LIST);
    break;

... you would also need to add the "digest_list" permission to the
system object class, but that's a one-liner in
security/selinux/include/classmap.h:

  { "system",
    { "ipc_info", ..., "digest_list", NULL } },

--=20
paul-moore.com
