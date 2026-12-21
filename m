Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850702;
	b=xF3SX/MgE8QNYMSrdYAgAi4ugnFNFx1M8AhrkQG3G1tNEQavMHm2i9HyaIqGhl91jrjx
	 mRQHT2UZWDnKFi+oXgPyRB1xhUU3TrpJaEMka+VlxvJormql3wYGY/2Wx0nfmsjTxprta
	 V927SYLI/mwrs3KGGS3JRzBmooFJuFyatHwxpEp9oQ4Gng4yWHhdCFS8T5MRQNBA4YsQa
	 4O97qIlcoZIoxrn0kZmiL4sjUvVZE19zEDL5fqkuHYd5uYOdpCzGNUMEEiAQN3IOn+0I9
	 Uf/hiOOavA7HTl0d/Drt1GkIaae0ECksRHT4klcRNkTiOPind0hLx05CxVOzQ9GYKwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850702;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=mr6dXzbNS/GBV50gtTnbesN6vp8w5nLxiH1sEYqQkL8=;
	b=2RfLKmziVzM6ZEd4cS1//Oq5IqIl9YwPmhYfwLMJDHImgFYfjdU5djDNNfDj9bn7qydf
	 +oFgQKJ0t5yBQVDOLjdsuJQm/RpRdcaOPYJPtDivxCXcsVM/rdEB3ZDBUStb1CkPKy/9J
	 vvPHh4RmDS9d5xG5IK4ysjcTlDQ6rdR7cEqdWD8ds+xyoMRUQYnONAcYBGFH1cerUk3u9
	 HupafOhCG681NKwKKpcULUDwFe7nju+AWvHVzgssZvPzLzwtNZkGty6KQAVzyiOPv/Yso
	 5yzQmWKbLH1x6Z6iJPDeLmZDuUMkZMsn5WFBlTfOZtxWjwfu2lHNDRuj6LDq6nXkNfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFioPO02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F09606A335
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 10:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFioPO02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492E81F000DB
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 10:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850702;
	bh=mr6dXzbNS/GBV50gtTnbesN6vp8w5nLxiH1sEYqQkL8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NFioPO02/lPShfF7EAvhkf/wERdW7m/h1x88He8aRhhgXvO3vsBwHIDjTZ1F7Akjj
	 qA9rgs1hxChZl0ZQoEALpGX+8LLz6KXwdx7fDvX+R8zQmqaoPenk3As9xYG48HieG6
	 15vu5kL0ZAe/Z5+2+ra6A7UkcikvbhZ173YSfFApQ4O5Y6kUi3HSkysYJFZbFTBkYy
	 h/0JPETHnnI3HKS3QpvUgXaUVQGX+ay57CUeumsmg0rExD+fvq70M0TArxLn/U4rNa
	 +cIe20TcYSX0L2drYcfzdjijBxX/o7tkdCOlAeg60yOV06fKx56o/TVD7xOi6NNvkk
	 yvr5Uj9wdzNSQ==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so4922a12.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 02:58:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEOnw3E8cUFeE1CqOAyVuh35o38qo2AqXtrH7NpYVdvsiPEvalREqhMffMp4lRXit77xKXW3FMWb8VwqzqG@vger.kernel.org
X-Gm-Message-State: AB4q+uH95FtV1bkjszg8aq9vgl3OclB/kgQgoOhZ0R6WbCINZGkMn9pZ
	IP0D+rw/ACPdGQwyY43SG/EmIJMquP636SLw02BCN4PG5reDbAI+/ByF9QOQtWSQfeb61qqEnv9
	sXE6fHLMvyVEtpGBPJZn3VG8NBtq1kmM=
X-Received: by 2002:a05:6402:52d7:b0:6b7:834c:ebaf with SMTP id
 4fb4d7f45d1cf-6cdb6c374ecmr3228313a12.12.1797850700948; Mon, 21 Dec 2026
 02:58:20 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221012820.74133-1-evanfengff@gmail.com>
In-Reply-To: <20261221012820.74133-1-evanfengff@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 21 Dec 2026 19:58:09 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-CkjN0N5mz23d+9jaOuLE6DYcoN29XgCr-H+hoHE9FDg@mail.gmail.com>
X-Gm-Features: Aa3M54oSCjLOXgmVDr526gUbPvAKshtBlvK0Ni7s2cVwoWXQhKMoMXH6Jm_VZKk
Message-ID: <CAKYAXd-CkjN0N5mz23d+9jaOuLE6DYcoN29XgCr-H+hoHE9FDg@mail.gmail.com>
Subject: Re: [PATCH] ntfs: check the new name of a hard link against windows_names
To: Yifan Feng <evanfengff@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -1797,6 +1797,12 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
>                 return -ENOMEM;
>         }
>
> +       err = ntfs_check_bad_windows_name(vol, uname, uname_len);
> +       if (err) {
> +               kmem_cache_free(ntfs_name_cache, uname);
> +               return err;
Please use goto out here to avoid duplicating the cleanup code.
Thanks for the patch.
> +       }
> +
>         ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
>
>         ihold(vi);
>
> base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
> --
> 2.39.3 (Apple Git-146)
>
