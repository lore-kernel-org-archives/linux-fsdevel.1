Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870388;
	b=jg5Rb0IfW1ns0CJzlgVj/VLTn9g2gdSEVJZqwmJJ5sV+raTvguaEX8FZ1Z3oxJ32KbI1
	 1hjJJFD9hvZArd+iJZ9vk/7y6eNYoqlmD9YkoZ/gXIO/YgoA0nDCokQTyuDI3NChbEChE
	 bUXIDIlrNNSZsGi3+CESXvDhnvfaeDWsjDTGHPxaXx6E0V7Yn4USDcMAgXa90Q/AFkbpf
	 7nuQ27qrmcqYgNxPlvEMH0HogtRgt7bsFem0uxeFYmnjiIZa2RrPt8PrKv0zxvTYIcJ0o
	 sWUSubs0N7uSbG6mkQNZKTLUWoSQpjyVbdb1QoHQth5TOky+XrLzO4Yv6w4AeGcyCxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
	b=WJ0LLo2qOd8zCfHak3RScdH/pA3qRIA6JQRsUE4hpBqfE7AqN8MJ9Y6lbbP7/PYFFWGm
	 HZT9mG16PoXki7u4EbXc8UIR0C8Nf6uCORg6LVFHCZQ3vYgnO5ukeLUmB2x3CTEGzcR46
	 tOPYjOlIGXaSwQRdr9pZ93P6mfmoDPPjzm+DJLcc59w88UReeAzJF88OkKT9QfDZ8lJz4
	 WtBWXZrdDxB1aWP/4BwCh0Z9ZBIijBcljvphWCKfC/K1Un37O+mnHjWwyGgCpiyWGvYm6
	 dhyqT+SwaFKClXnxMn7ox0rpFc6rK34zp333Vug4a1A2mWaksmRU11x0m3YG9eAA/5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Mx4DlfI0;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7551606A334
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 16:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7551606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Mx4DlfI0
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b098d8ce5so317502685a.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 08:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797870387; x=1798475187; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
        b=Mx4DlfI0s4kigVqeK0HUXN/9xbARWjqlxexsMi9wUpuzNpWH+mRtahh3CA0ftxqOoU
         PXR2V9ZFJMk80Qdza1FR7ulrFN560s6OGUBBySL5GO5rnl9zuQfI/iy+rvbw1lNs15j6
         2+Voos0BmC5+CMwFw0x9Fd5KFvKFgCumyTAuDKT8ed4Elmw8fKAAQ1u0M5deIqQeTJ98
         owBYTk/1yh7DJZBEQZtpnz/vBk7IflJHAYDgcCeBjcM3spcU1CUn58oD2xGTU1w5uy2Q
         uBPKAyL+J5GAf7wE3met1+3rHHuQd3/B+REAgcINvfm7zjFLr2bbY7HuNXDKrwhk3HJw
         ty/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870387; x=1798475187;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
        b=Ik04zXrT4KFUlo6gdhDZ5/5MjOYUmnhG74Kh9TCFoVPdgfzUIMC0x4H2aDgwPEhVfx
         k2pGK3yazmvJj1/aLXzqkvQzJdcU7iE0kykGy65jzka2dJai4gHKJyvyJMu/E0WkiebV
         DslfUZzwwW/x9TrYJfYZxDB7FaYJh/sArSp/5WJq8KglEb6Gz6aFK0Nwf2YH6GuYh+22
         Yb+abNz447rPfgcubLGiEYyvABZfdZEK68aLUlwE7ZMZVMoZfkUKEUqHTCh/XucgpdiP
         C78Xc8Bcfs3m5X9iHW3t9xGD9hco4+4xUkuYKsrwIBQTIyDqaMS398k/3dbfq4wI2Hx4
         cl4Q==
X-Forwarded-Encrypted: i=1; AL+hErFfJAtvaZ0YqZu/zBZ9sPOdKskpcuRZ30NC7sleAdS9QkGKoDC5YjEIqXQqyGZnhdge096TWOjko6hbCpq3@vger.kernel.org
X-Gm-Message-State: AB4q+uFgurMEIP0k5YToEwmzBucKECWWlLjBL3QkzDc+buN9gFmyVakM
	3aW1IOgxgBYEQOGD+Yg12oEfMGbw0+tWMJ1/AM6U2P5kPFHCO3juFyvIhxfk+gafqA==
X-Gm-Gg: AZFdTZe6XJ2oLaIoooV3pldWqaU6mUUH6PXB4DKMI3CGgQoiSjYuR2YDFkZCWjshe9A
	wtNumGWFVq1PAJ8GoWbD8vRnqQ6LlfJ14/Rs67qQe8lv/i1haWv3cXMF+7jCIyX2C/zxZFkjLZD
	0Bhc78NAiar3yTsGcUH+1DmSmF4LvvxDP/fIt8sWXJTx8+esswEkhumn4ayNPsABwF0aDy+1FX2
	VCoqhQtvduyAHxTQ2XOnrBd+Y1Hf7rcKTJLidj1yhrYVHCECqMQ2cB7d5PmKmL7+Lkdkwo8hzJW
	Md4NVB2tvsKiSBuU68PNObxdzJYoItblc7i2PKQKpvN5JEfFCzKqh6/9xC08IXUZVMYWP+GLSFL
	jr/bVXBLR5AUf5g90xVwCTdd1XuPEtgetWYWfbdf0y4DJyiJuQANBK7dc2Gfh7CkfgH/GvH2c5U
	FzFzob63thkeHPz7sSMXX4OjEUU7pd+6aNtjhiBrRdZGLbOm/ich/OpwVupaKVkA4cV+0tf0Ar2
	WrsfI9ztx+p5gWjO4tsT+0TeWDKRq6HDKcyOklQVEmkKi2t5jevEhN+d/1q+mMlRkdpe8EjIBMu
	sbj1ios+q0dVRFS+UUh/L0euJdbsAudHWGHzFJpyR0rHNmJEEahnt5h08pvJT6GztVhKgjiUvin
	TMEkJklWAAFQga81C+g==
X-Received: by 2002:a05:620a:414f:b0:94a:c232:5bf3 with SMTP id af79cd13be357-951dd4bc941mr1482786285a.48.1797870386452;
        Mon, 21 Dec 2026 08:26:26 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9527177d31bsm511601485a.9.2026.12.21.08.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:26:25 -0800 (PST)
Date: Mon, 21 Dec 2026 11:26:23 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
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
In-Reply-To: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>

On Mon, Dec 21, 2026 at 03:55:14PM +0100, Krystian Kaniewski wrote:
> When a user writes a file path to a configfs attribute (such as the
> lun.0/file attribute of the USB mass storage gadget) and the path resolves
> to the same configfs filesystem, lockdep reports a recursive acquisition of
> the sb_writers lock on the same superblock. Because configfs attributes are
> regular files, vfs_write() acquires sb_writers via file_start_write() for
> the configfs superblock before invoking the store handler. The call chain
> vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
> filp_open(), and mnt_want_write() then attempts to acquire sb_writers again
> on the same superblock. Because configfs and sysfs cannot be frozen, this
> report is a lockdep violation rather than an actual hang.
> 
> Fix this in fsg_lun_open() by resolving the filename up front with
> kern_path() and validating that the target inode is a regular file or block
> device before opening it. The resolved path is then opened with
> file_open_root() instead of filp_open() and released with path_put(). The
> type check of the opened file is kept as before.
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> ---

I don't understand how this change improves the locking situation.  The 
original code called filp_open(), which has to go through the steps of 
resolving the filename and opening the file, requiring the sb_writers 
lock.  Your new code splits these two steps into kern_path() and 
file_open_root(), but the same operations as before are carried out.  

Why doesn't the new code also require the sb_writers lock, given that 
it's doing basically the same thing as the old code?

Alan Stern

> Changes in v2:
> - Restore the file type check after opening the backing file, as requested
>   by Alan Stern.
> - Keep rc initialized to -EINVAL and use a separate variable for the
>   kern_path() error.
> 
> v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/
> 
>  drivers/usb/gadget/function/storage_common.c | 21 ++++++++++++++++++--
>  1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index f026cb714ee1..4251108e5109 100644
> --- a/drivers/usb/gadget/function/storage_common.c
> +++ b/drivers/usb/gadget/function/storage_common.c
> @@ -24,6 +24,7 @@
>  #include <linux/file.h>
>  #include <linux/fs.h>
>  #include <linux/kstrtox.h>
> +#include <linux/namei.h>
>  #include <linux/usb/composite.h>
>  
>  #include "storage_common.h"
> @@ -182,21 +183,37 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  	struct file			*filp = NULL;
>  	int				rc = -EINVAL;
>  	struct inode			*inode = NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
> +	int				err;
> +
> +	err = kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (err) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return err;
> +	}
> +
> +	inode = d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
>  
>  	/* R/W if we can, R/O if we must */
>  	ro = curlun->initially_ro;
>  	if (!ro) {
> -		filp = filp_open(filename, O_RDWR | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
>  		if (PTR_ERR(filp) == -EROFS || PTR_ERR(filp) == -EACCES)
>  			ro = 1;
>  	}
>  	if (ro)
> -		filp = filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
> +	path_put(&path);
>  	if (IS_ERR(filp)) {
>  		LINFO(curlun, "unable to open backing file: %s\n", filename);
>  		return PTR_ERR(filp);
> 
> base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
> -- 
> 2.53.0
> 
