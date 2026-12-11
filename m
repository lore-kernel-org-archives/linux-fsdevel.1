Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003870;
	b=ckB4puVLAYaJHNtq9HuvjWqePKb6rZHDPzOk59KeWs5o0MZ7iB8AWZE0KONZtKMLZumU
	 PguOgebHRIBM0b73j+OwD4CkjRfSRiHkw2ATok7yywrQRXcvip9BHQbBWoa/roNOF2aah
	 EEi3Za5oB4pX+IlvNQBC7pVrOP0+XFXUKj6120Ad8hU3CZfl93bu3wgXKdzBrszwlYVGA
	 sz1vnPxzUbTMvOwJVmx9k5OXIlAYaJ2yyNdrJMYxkuME6S0ZYIXdv0L0BV5A169+OBXtj
	 m1Y2TwQyZwVEyxU4qk5rZJvxK+DE1SJrNUNNZhOqA+ZIsGi9OtcLgfIzvNKyywJVOfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
	b=wlZtF6SYjfTCVuLd+VuS1gdCQJasrVa3SUh4F/z1gPbBBiWMe31AZtARYMIa1X5+/HUz
	 ORr2WTBOjkdxCYwmT2ojGl68lUdJZZf6szDWhJWV8BUlJuKo5/xFCiOHPGj2KWUYj/Svf
	 v8i53NQVIpS9Cnq/uPQtaSypWhhGc4IlAMELHOK7Y/gm7hm6OmHzcHJTJ0+fW6ePKvHVW
	 VtcE/E70B+4RHmo2eBz3oMc344OmatW4cdw2w9qAcuZpcQwQPjOJhwCrE1w+oHPO+Nma2
	 n5XiwF0C6ydr6ef/qS3SJPNJ4TCQhrcQc8Q8CuGd2KnChLO+33gpxj570souZUxe+Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VJVuGaXe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11B2606A33E
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11B2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VJVuGaXe
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so825097f8f.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 07:44:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003867; cv=none;
        d=google.com; s=arc-20260327;
        b=svoACO+A524ypMBcsPwZlo0caE+JFbfpnFlyE5xTCtWmz6g6XLktJVuOa/U18gHrff
         ahtmQRtqjDr031LzGsTWjxBW1Y2wajU2QRJ/6ksxYQjbDk7q+ariUI9tjvOFWEBX/kZv
         8sW3FKzROPQuBDg0Z+cXHzaA+IilhkBQof26mkHLoJkXm+3gOrNZu29IMGju+vlRPOL9
         q0lf9gBzEoJHBdNxIK+unJoychn5VTcJz3RPq4JbZKZr8GqN4ZZPJhW3Uwmip83Sx614
         UqpTzCC17IFVAb3guiRLxwgkKMYxjqd2pCef+HdY0FE5yfr3Knw9ZMAtBNqYpp+7uwZz
         YboQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
        fh=GvmYeSBkQlM0huqaCFvTu8Ngfvt4w3BxtUTOd9VVbhM=;
        b=oXa1EMpQuWu1FPzVCPPfh8Rt3mdCezikUBPrRw95cWXw2dJ9i7B01GrsuQ6T0hJSLo
         ysCyvyC8x6VyXpPCrz3eIiLwyyr1kSHd3YHVsjKCzoaviPHFht7ZDDFp82aEsv3snYrB
         H5O2ux9Fn+KX8jj00PNOVEujUy4nTTQYcrpxMOaz1TjplpEn3zg0EFyKrRP1jxyQHicL
         DIZvWoci9yiv2jIb69f/asiZJm2w64UUL45ws9zg7e8SN1Xpub5Vb5A3D3fbHjx/e3Nu
         +9qoG0Ic+YTrFiCYKmJj+iA8yrS2IucaF2Pf+jWJJdTQeTn7GEYInvgVayptxwUY8tYk
         6BFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797003867; x=1797608667; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
        b=VJVuGaXeNxgQLAZFk+hb2MJVzSnLzEHtKPqT/fBnnWqNYHdYgXB0jMUhT9joXH437A
         B3doZ8sF1fCdLdCjVGR3t2vK/nbdXMNI4kiucxY0qNtQPJFBNqvEs0PSH4QN1nDsmtDv
         EOKuRniOwQo1BKmu5lmt0soG/J+Z2euVQz5R5Z02akDPhhNpW2RajqB4jTXiT+exzuSb
         UHplZPavz4fokCohSaaxphrmkFQmlrsYFXmlABtWhVLaKyoh7cq6KPn5mbHiLOjoZcVK
         hUIBqt0yAlyKWY2Y27+LzphfzaBwA9qN1d4CJs5yNuvPcvVQfVERCICH+aU99X/gabLE
         C24w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003867; x=1797608667;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
        b=zfzV5KIGhBOnUPFeCkJHZci6vxG4SFbnfPmf7ZB51a4FeSUFB4DyZNJ2eJa1Kyk/Z/
         0148S4km22+mY3wA/ohdyzsuUyAaJCDS2Bd/d4JkCtBBH5aQlzaS7j1H9jz4MA4xlEaN
         +LtoYW9H4iLZse+pB8KdpuUSOLyQ8CkF/mPNXJPsXviWDp26XKwACnbMepE0NuEcz0bD
         HMnUHJKdOCZlZSa8l7MTQsoT99iweBEyqVqkIGyreg0iwkyQBEIZ4SSbpqZpxMbiJPqZ
         H5rozz10BatIq3bemKtwjUM1otOMEWborUhSRdFju3MyBNsMW6ivUI4mV/xKOMlnjrTT
         etzg==
X-Gm-Message-State: AB4q+uHUgsxUCkW/urGVTwf17OaLWfQ1IN6WYJCVJxpzyPm2p+8GV3hC
	J/luXiI2RWUEBJXVn5ZzzGJguEMhBurd4HkahzDDe7z45LmvW1ll9ampu0gR26gJqk0hCUTeNx/
	AS35mgAXQcec2wt3aWy0l/fRQ/hA8Ly0BOShw3djb/Q==
X-Gm-Gg: AZFdTZfkRTWSk1s8z8swFDsl02/dcJWwUf+mBBGa2rbKUxLRE7WcfGXstNeXpZ2FiVg
	samHekYrQ+jOaB06BA5+2EswTqczut3HljCbQ2V0MXUwYn6sI69S8THfrl1GZ4yrjn4qvjNByz5
	1MJOBoGYi8W6cCPK3sQJgZnGt9WKxdkxrO2D/X3PPsBLxinxMyMPKTSy950Mo8gzbaslyKiob4d
	WkibwjBWAVRD7zcn40A6imb3kNvdQQJ8pUBsufsVPIRZQGwDrtT2a1YSKy52A+OZHA7IvxCdrKu
	6P2AvR3S4qrxqv/+iJ2AiVAqj3Qgh3Xppr3Zg5ZnfcUMunjpbmy/Ev/wYjw+L88m3885FMFElQo
	Ra5R3KjOtGGgaZknSjDSjlguDDzSeyfN/QIurwBVUq3Tu1q/uiSi/gR04XM5Nje7AtvsxiBj21h
	kT/TmK/7rhGk9NGXKTxA8pDt/1KDY2pMaFoIRQZIQ2XhcC1yaF3K9aPGo=
X-Received: by 2002:adf:e007:0:20b0:4be:385b:afde with SMTP id
 ffacd0b85a97d-4e33f316b4emr4149068f8f.46.1797003867304; Fri, 11 Dec 2026
 07:44:27 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211154059.778777-1-neelx@suse.com>
In-Reply-To: <20261211154059.778777-1-neelx@suse.com>
From: Daniel Vacek <neelx@suse.com>
Date: Fri, 11 Dec 2026 16:44:15 +0100
X-Gm-Features: Aa3M54rblrsnODLdPFHQMT99RM7RGm3goW7HTtUvKhpZubcg7Wht3t2odEW_-Xc
Message-ID: <CAPjX3FcAxmh5SNHxijBKBxcPWOozqVJ+_FBMqbV4O_=MjfWOpg@mail.gmail.com>
Subject: Re: [PATCH v2] fscrypt: Don't limit filesystem to 8 devices
To: Eric Biggers <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 16:41, Daniel Vacek <neelx@suse.com> wrote:
> When a blk_crypto_key starts being used or is evicted, fs/crypto/ calls
> fscrypt_get_devices() to get the filesystem's list of block devices,
> then iterates over them and calls blk_crypto_start_using_key() or
> blk_crypto_evict_key() on each one.
>
> Currently, the block device pointers are placed in a fixed stack array
> of 8.  This will be a limitation for btrfs implementation which may
> use more than 8 devices.
>
> Instead, let the filesystems iterate over their block devices and call
> the given functions themselves.

v2: addressed a build issue and documentation fixes suggested by Sashiko

> Signed-off-by: Daniel Vacek <neelx@suse.com>
> ---
> To: Eric Biggers <ebiggers@kernel.org>
> To: linux-fscrypt@vger.kernel.org
> Cc: linux-fsdevel@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-f2fs-devel@lists.sourceforge.net
> ---
>  fs/crypto/block.c       | 65 ++++++++++++++++++++++++-----------------
>  fs/f2fs/super.c         | 30 ++++++++-----------
>  include/linux/fscrypt.h | 22 +++++++-------
>  3 files changed, 63 insertions(+), 54 deletions(-)
>
> diff --git a/fs/crypto/block.c b/fs/crypto/block.c
> index 67df7cdbacaa..f953d859e3cf 100644
> --- a/fs/crypto/block.c
> +++ b/fs/crypto/block.c
> @@ -22,16 +22,6 @@
>
>  #include "fscrypt_private.h"
>
> -static unsigned int
> -fscrypt_get_devices(struct super_block *sb,
> -                   struct block_device *devs[FSCRYPT_MAX_DEVICES])
> -{
> -       if (sb->s_cop->get_devices)
> -               return sb->s_cop->get_devices(sb, devs);
> -       devs[0] = sb->s_bdev;
> -       return 1;
> -}
> -
>  static unsigned int fscrypt_get_dun_bytes(const struct fscrypt_inode_info *ci)
>  {
>         const struct super_block *sb = ci->ci_inode->i_sb;
> @@ -75,6 +65,40 @@ static void fscrypt_log_blk_crypto_impl(struct fscrypt_mode *mode,
>         }
>  }
>
> +static int fscrypt_for_devices(struct super_block *sb,
> +                              fscrypt_device_key_func device_key_func,
> +                              const void *args)
> +{
> +       if (sb->s_cop->for_devices)
> +               return sb->s_cop->for_devices(sb, device_key_func, args);
> +       return device_key_func(sb->s_bdev, args);
> +}
> +
> +struct fscrypt_start_using_key_args {
> +       const struct blk_crypto_key *blk_key;
> +       struct fscrypt_mode *mode;
> +};
> +
> +static int fscrypt_start_using_key(struct block_device *dev,
> +                                  const void *args)
> +{
> +       const struct fscrypt_start_using_key_args *my = args;
> +       int err = blk_crypto_start_using_key(dev, my->blk_key);
> +
> +       if (err)
> +               return err;
> +
> +       fscrypt_log_blk_crypto_impl(my->mode, dev, my->blk_key);
> +       return 0;
> +}
> +
> +static int fscrypt_evict_key(struct block_device *dev,
> +                            const void *blk_key)
> +{
> +       blk_crypto_evict_key(dev, blk_key);
> +       return 0;
> +}
> +
>  int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>                                      const u8 *key_bytes, size_t key_size,
>                                      bool is_hw_wrapped,
> @@ -87,9 +111,7 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>         enum blk_crypto_key_type key_type = is_hw_wrapped ?
>                 BLK_CRYPTO_KEY_TYPE_HW_WRAPPED : BLK_CRYPTO_KEY_TYPE_RAW;
>         struct blk_crypto_key *blk_key;
> -       struct block_device *devs[FSCRYPT_MAX_DEVICES];
> -       unsigned int num_devs;
> -       unsigned int i;
> +       struct fscrypt_start_using_key_args args;
>         int err;
>
>         if (is_hw_wrapped && !inlinecrypt) {
> @@ -118,13 +140,9 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>         }
>
>         /* Start using blk-crypto on all the filesystem's block devices. */
> -       num_devs = fscrypt_get_devices(sb, devs);
> -       for (i = 0; i < num_devs; i++) {
> -               err = blk_crypto_start_using_key(devs[i], blk_key);
> -               if (err)
> -                       break;
> -               fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
> -       }
> +       args.blk_key    = blk_key;
> +       args.mode       = mode;
> +       err = fscrypt_for_devices(sb, fscrypt_start_using_key, &args);
>         if (err) {
>                 if (err == -EOPNOTSUPP && is_hw_wrapped)
>                         fscrypt_err(
> @@ -148,9 +166,6 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
>                                       struct fscrypt_prepared_key *prep_key)
>  {
>         struct blk_crypto_key *blk_key = prep_key->blk_key;
> -       struct block_device *devs[FSCRYPT_MAX_DEVICES];
> -       unsigned int num_devs;
> -       unsigned int i;
>
>         if (!blk_key)
>                 return;
> @@ -159,9 +174,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
>          * Evict the key from all the filesystem's block devices.
>          * This *must* be done before the key is freed.
>          */
> -       num_devs = fscrypt_get_devices(sb, devs);
> -       for (i = 0; i < num_devs; i++)
> -               blk_crypto_evict_key(devs[i], blk_key);
> +       fscrypt_for_devices(sb, fscrypt_evict_key, blk_key);
>
>         kfree_sensitive(blk_key);
>  }
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 1071059f2cc2..c1a1ca83a7ca 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -3853,27 +3853,21 @@ static bool f2fs_has_stable_inodes(struct super_block *sb)
>         return true;
>  }
>
> -static unsigned int
> -f2fs_get_devices(struct super_block *sb,
> -                struct block_device *devs[FSCRYPT_MAX_DEVICES])
> +static int
> +f2fs_for_devices(struct super_block *sb,
> +                fscrypt_device_key_func device_key_func,
> +                const void *args)
>  {
>         struct f2fs_sb_info *sbi = F2FS_SB(sb);
> -       int ndevs;
> -       int i;
> -
> -       static_assert(MAX_DEVICES <= FSCRYPT_MAX_DEVICES);
> +       int i, err;
>
> -       if (!f2fs_is_multi_device(sbi)) {
> -               devs[0] = sb->s_bdev;
> -               return 1;
> -       }
> -       ndevs = sbi->s_ndevs;
> -       if (WARN_ON_ONCE(ndevs > FSCRYPT_MAX_DEVICES))
> -               ndevs = FSCRYPT_MAX_DEVICES;
> +       if (!f2fs_is_multi_device(sbi))
> +               return device_key_func(sb->s_bdev, args);
>
> -       for (i = 0; i < ndevs; i++)
> -               devs[i] = FDEV(i).bdev;
> -       return ndevs;
> +       for (i = 0; i < sbi->s_ndevs; i++)
> +               if ((err = device_key_func(FDEV(i).bdev, args)))
> +                       return err;
> +       return 0;
>  }
>
>  static const struct fscrypt_operations f2fs_cryptops = {
> @@ -3888,7 +3882,7 @@ static const struct fscrypt_operations f2fs_cryptops = {
>         .get_dummy_policy       = f2fs_get_dummy_policy,
>         .empty_dir              = f2fs_empty_dir,
>         .has_stable_inodes      = f2fs_has_stable_inodes,
> -       .get_devices            = f2fs_get_devices,
> +       .for_devices            = f2fs_for_devices,
>  };
>  #endif /* CONFIG_FS_ENCRYPTION */
>
> diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
> index ecf825cafa6a..004d924f8e5d 100644
> --- a/include/linux/fscrypt.h
> +++ b/include/linux/fscrypt.h
> @@ -52,11 +52,11 @@ struct fscrypt_name {
>  /* Maximum value for the third parameter of fscrypt_operations.set_context(). */
>  #define FSCRYPT_SET_CONTEXT_MAX_SIZE   40
>
> -/* Maximum supported number of block devices per filesystem */
> -#define FSCRYPT_MAX_DEVICES    8
> -
>  #ifdef CONFIG_FS_ENCRYPTION
>
> +typedef int (*fscrypt_device_key_func)(struct block_device *dev,
> +                                      const void *args);
> +
>  /* Crypto operations for filesystems */
>  struct fscrypt_operations {
>         /*
> @@ -181,20 +181,22 @@ struct fscrypt_operations {
>         bool (*has_stable_inodes)(struct super_block *sb);
>
>         /*
> -        * Retrieve the list of block devices to which the filesystem may write
> -        * encrypted file contents.
> -        *
> -        * This writes the block_device pointers to @devs and returns the count
> -        * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
> +        * Walk the list of block devices to which the filesystem may write
> +        * encrypted file contents and call the given function on each such
> +        * a device.  The given device_key_func() may possibly sleep so any
> +        * for_devices() implementation should call it from preemptible context.
> +        * for_devices() should also return and pass with the first error
> +        * from the device_key_func().
>          *
>          * If the filesystem is block-based and can use multiple block devices
>          * (other than block devices that aren't used for encrypted file
>          * contents, such as external journal devices), then it must implement
>          * this function.  Otherwise it's not needed.
>          */
> -       unsigned int (*get_devices)(
> +       int (*for_devices)(
>                 struct super_block *sb,
> -               struct block_device *devs[FSCRYPT_MAX_DEVICES]);
> +               fscrypt_device_key_func device_key_func,
> +               const void *args);
>  };
>
>  int fscrypt_d_revalidate(struct inode *dir, const struct qstr *name,
> --
> 2.53.0
>
