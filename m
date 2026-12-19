Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662963;
	b=t5+gyjYWNTtmKC9oAHCIcTrjdd3Om1S0QfmwdaGnkMnIXd5kvOUvzKCaqinW0u8izLV9
	 vEeyo2W3C7TP36BdYTwGCCdhpk6QkV4jXnXXb8s+RHnzjc7xk0ewW70RBqdiD5e2B0lQv
	 ZJ0GPspP2A1g7qhyr665CJo70qZFqcasPitA66mY74yZM+ysquwLExWrbu4xBPITgkSSn
	 PFdMiCyL6PHwcCSUnd+BO0jJtBfEU8opBFqBLleNEaDYlhaC5gYVwcAyUt95wHdKyUZWw
	 zJgD3jn3qxKHnPmly/7WiFk5mZMIu7kI7Z+JYgeeWOnRKhzXVSCJpS8jAK/eONpuSEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=RvFz4nOM4r5Cj1e4Xy6f0iIqriYsM+cTGKHklV9sIm8=;
	b=SdxPJ0mfmcuw2cnFDO/TwKbbnXINTB7GwKzmNed3KV1nRMMjyHTRnKj3aZp8UGh8WW6O
	 YBrCCWphEwAlDQTsTDejf278CRflFfl4/X1FDvIHCPW+bbPmt/ja12iAYDHPAzN9kiNM0
	 Z0TMepFw3I29SwkjTyjwOuYn3izN4CJGKsDBcF+obglld1WeVzCK0aiod2aV0UPM+2PRU
	 ygH30iPv1KG7ZyxW3Fw33UKW1CkpOnCa9MzK4v6edgD8m4S9tXu/N1mhsWF7e5f9xMWFP
	 XBTZXDQE2pmsPD6mTpF05qnHaZHhGKNmV3hSqdCtTyTIe/r5MAhmdzkWiXJqStOhIew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7eo2YlJ;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C784A606A332
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 06:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C784A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7eo2YlJ
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-74ab99038afso1826729137.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 22:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662962; x=1798267762; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RvFz4nOM4r5Cj1e4Xy6f0iIqriYsM+cTGKHklV9sIm8=;
        b=L7eo2YlJ35vZPXqG5QunsOR3ruW8DHH04ndbt84xOEhLDyyOrgP0UhcDZBXzhzw926
         9iyeAXJpfiKLAldyMQM+bFFqFwqMHMNMpeu+aajCeWjQbuanyouKsKPJmObuCsJr5UvB
         qEkUc/S+SQpet4U7T5H8r/Lv6GHNcuGwSE+PuJIFU1a1z48Q7/I94pXm1nV7GxGyjG8f
         WHZi++Xo+MGH0IKup0SPwjTFkVaAFqhjSup0IKdXn5/61/L22tHFM6Q+hh5/XwvVt7aB
         QYaSN2nmIYGvfzLR6tiRPqs8hprV4H/4d4iNv2bE41wsftV77om1+cWGga9wIpjrJ1/G
         A9mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662962; x=1798267762;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RvFz4nOM4r5Cj1e4Xy6f0iIqriYsM+cTGKHklV9sIm8=;
        b=K4YX2qmf7+amcyUOhKAhtI1P/B+vkyEzPcvqNeVCj6hhAOdukx+8smdYHfam5Rrl7/
         1c6MrIgV4fL+kY1kbDDyZM1enpsmNV0m7a3hvTX7bDRs6RFPgrc5B+JMTCdUu2pvb3YF
         ikf+lhjQol3iGVE1vh3bS8Za8IigBPKtR6DCNaK5wV8Exs92N+9bbeD/H0CeNQY7uE0L
         X0IoadbdZAKkdg4IHCRcd7vbihPISUMtfHbQs4/H4Juar8SFgMA+8zY3tPrS2hXgXbZl
         BKXXr/1+ETtch4wiF8q96qQ6yWuAmeSnZppMx9KBTT3EEhokOhl30UJcYbHYLsbxiTT+
         xoIg==
X-Forwarded-Encrypted: i=1; AL+hErGM5Nv+CEAtx9SsuNwx7DPIie4tSs1Qs74C6GsqxfzjHi8I6nbu3Sr5vROgZMWOPZKjCfj/EF9XgwigvTiU@vger.kernel.org
X-Gm-Message-State: AB4q+uFUaFcsSk/NKeYNwbFQEIgzcwKaDFnGnPiWcuyIKXiR6AFoJXY2
	L+J165+MqayhpvRBFWkga8JwrcEmGj95SLYjDG2Eqw/EmHfO/yxN5j+T
X-Gm-Gg: AZFdTZcJkGWMpjlyPAnLQ/otn2Zt8AljCenapRUrSU11M9nrZNm4/fZVG9xqU2iGgyy
	AXa10SBPZz//jRZgckUk/vct2jEa2AuAJTXBLPnWU69A8vlBgQJihmX59BTykdgIEPlwyvLXXdW
	I2F4JCvCbRwzRKvlupKBjVcryb16ZYxilcgg2pDkoBj2EMzaQAfOWERMABkKRUTHWDY5BitR+yE
	/NGaPchPNKoYo7sG5AUvOYTpyLueKEX6z3mN76NPPafBAxLDgfCZapuV1awMOk/PQiSJaY8mQKU
	Xda+lYvTQWpxbepSOVjc6H7AQLS2aMCLroLIppFDVmV53iB2K2WLM0v+q4+ehzmR0IYRB9wjV/7
	fOqCThoFJRimdl5PJyC58kkFfyHKSW5tX031UJhSwAcyboOFNPf1irhy+tCDvM6u4WA3We5Es2r
	gZpCxfy14ZQIRwQOTbxnIgbyto2h1gqgQ3QNCSGVDLLwk7sCiw43ZztWbQMAoAcf7GpVSFzKxnx
	Sz8Qu0KAb7pcYNAcsNOJmMHT1AmYzYHXjbGOeOMvnzdjBlaKjdUOCMcs7ZP4rUoHI4vCM4n0bDN
	G0ORIXp+1iddyTU7Il7/H0/9KlWHbfCF1WC3vjUsoMchHcINIEo27Lezqe5VMvm8Mi+b3Ojgbfp
	VY3EZ2VfiU/1sAQwJ6iGC93AuuURw46cVNmei+o8qrOv2jAi2LTqj3tUx
X-Received: by 2002:a05:6102:4498:b0:7db:320c:8f3a with SMTP id ada2fe7eead31-7dd908e79cbmr273602137.27.1797662961536;
        Fri, 18 Dec 2026 22:49:21 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm314495137.9.2026.12.18.22.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:49:20 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:49:17 -0800
Message-Id: <DNOIC1WIL7QU.IGQRR2DV7CQG@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Josef Bacik" <josef@bacik.io>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Mykyta Yatsenko" <yatsenko@meta.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Christoph Hellwig" <hch@infradead.org>,
 "Matthew Wilcox" <willy@infradead.org>, "Darrick J. Wong"
 <djwong@kernel.org>, "Christian Brauner" <brauner@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Shuah Khan" <shuah@kernel.org>, <bpf@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 1/2] bpf: add bpf_file_readahead()
In-Reply-To: <20261211-b4-bpf-file-readahead-v2-1-4a0e6325a0fb@bacik.io>
References: <20261211-b4-bpf-file-readahead-v2-0-4a0e6325a0fb@bacik.io> <20261211-b4-bpf-file-readahead-v2-1-4a0e6325a0fb@bacik.io>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 07:09 AM Josef Bacik <josef@bacik.io> wrote:
> Add bpf_file_readahead(), which has a worker call vfs_fadvise() with
> POSIX_FADV_WILLNEED, so that the program can try again later.  The worker
> uses the credentials of the file's opener, and charges the cgroups of the
> task that the program runs in.

This is quite heavy.
can we defer vfs_fadvise() to that task, like fput() defers __fput() ?

  task_work_add(current, &ra->work, TWA_RESUME);

The work runs on return to user space, outside of rcu_read_lock_trace().
systing can call the kfunc from a syscall prog in its own thread.

Then no need for bpf_file_ra_wq, bpf_file_ra_tab, the lock, the limits,
the memcg/blkcg switch and __fput_sync().

> The worker may wait for the file system for a long time too, so there are
> only 32 work items, and one super block can't have more than 8 of them.

One stuck FUSE server with 4 mounts can still take all 32:

  bpf_file_ra_work()
    vfs_fadvise()
      fuse_readahead()
        fuse_send_readpages()    waits, no timeout by default
    ra->inode = NULL             not reached

Then every prog on the host gets -EBUSY, even for files on ext4.

> +	ra->file = get_file(file);

This can keep the file open after the task closes it.
With a prog on lsm.s/mmap_file, like in patch 2:

  task                           worker
  fd = open("foo", O_RDWR)
  mmap(fd)
    bpf_file_readahead()
      get_file()
                                 vfs_fadvise()
  munmap(), close(fd)
  execve("foo")  <- -ETXTBSY
                                 __fput_sync()
                                   put_file_access()

The diff below replaces patch 1.
It's a vfs kfunc, so it goes into fs/bpf_fs_kfuncs.c.
What changes:

                       series               diff below
  -------------------  -------------------  ------------------------
  stuck server blocks  shared work items    the calling thread
  ref from mmap_file   can outlive close()  gone when mmap() returns
  call from bpf_wq     works                -EOPNOTSUPP

Pls check that systing still gets symbols for 98% of the frames.
I compiled the diff, but didn't run it:

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 35ccd98..4eca951 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -1,12 +1,14 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Copyright (c) 2024 Google LLC. */
 
+#include <linux/backing-dev.h>
 #include <linux/binfmt_misc.h>
 #include <linux/bpf.h>
 #include <linux/bpf_lsm.h>
 #include <linux/btf.h>
 #include <linux/btf_ids.h>
 #include <linux/dcache.h>
+#include <linux/fadvise.h>
 #include <linux/fs.h>
 #include <linux/fsnotify.h>
 #include <linux/file.h>
@@ -14,6 +16,7 @@
 #include <linux/lsm_hooks.h>
 #include <linux/mm.h>
 #include <linux/net.h>
+#include <linux/task_work.h>
 #include <linux/xattr.h>
 
 __bpf_kfunc_start_defs();
@@ -498,6 +501,70 @@ __bpf_kfunc struct inode *bpf_real_data_inode(struct file *file)
 	return d_real_inode(file_dentry(file));
 }
 
+struct bpf_file_ra {
+	struct callback_head work;
+	struct file *file;
+	loff_t offset;
+	loff_t len;
+};
+
+/* Runs on return to user space, outside of rcu_read_lock_trace() */
+static void bpf_file_ra_work(struct callback_head *work)
+{
+	struct bpf_file_ra *ra = container_of(work, struct bpf_file_ra, work);
+	loff_t off = round_down(ra->offset, PAGE_SIZE);
+	struct file *file = ra->file;
+	const struct cred *old_cred;
+	loff_t end, step, len;
+
+	step = (loff_t)max_t(unsigned long, file->f_ra.ra_pages,
+			     inode_to_bdi(file->f_mapping->host)->io_pages) << PAGE_SHIFT;
+	end = min(ra->offset + ra->len, i_size_read(file_inode(file)));
+	if (!step || (current->flags & PF_EXITING))
+		end = off;
+
+	old_cred = override_creds(file->f_cred);
+	while (off < end && !fatal_signal_pending(current)) {
+		len = min(end - off, step);
+		if (vfs_fadvise(file, off, len, POSIX_FADV_WILLNEED))
+			break;
+		off += len;
+		cond_resched();
+	}
+	revert_creds(old_cred);
+	fput(file);
+	kfree(ra);
+}
+
+__bpf_kfunc int bpf_file_readahead(struct file *file, u64 offset, u64 len)
+{
+	struct bpf_file_ra *ra;
+	int err;
+
+	if (!(file->f_mode & FMODE_OPENED) || !(file->f_mode & FMODE_READ))
+		return -EBADF;
+	if (!S_ISREG(file_inode(file)->i_mode) || (file->f_path.dentry->d_flags & DCACHE_OP_REAL))
+		return -EINVAL;
+	if (!len || offset > LLONG_MAX || len > LLONG_MAX - offset)
+		return -EINVAL;
+	if (current->flags & PF_KTHREAD)
+		return -EOPNOTSUPP;
+
+	ra = kmalloc_obj(*ra, GFP_KERNEL_ACCOUNT);
+	if (!ra)
+		return -ENOMEM;
+	ra->file = get_file(file);
+	ra->offset = offset;
+	ra->len = len;
+	init_task_work(&ra->work, bpf_file_ra_work);
+	err = task_work_add(current, &ra->work, TWA_RESUME);
+	if (err) {
+		fput(file);
+		kfree(ra);
+	}
+	return err;
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(bpf_fs_kfunc_set_ids)
@@ -584,11 +651,21 @@ static const struct btf_kfunc_id_set bpf_fs_kfunc_set = {
 	.filter = bpf_fs_kfuncs_filter,
 };
 
+BTF_KFUNCS_START(bpf_fs_common_kfunc_ids)
+BTF_ID_FLAGS(func, bpf_file_readahead, KF_SLEEPABLE | KF_PERFMON)
+BTF_KFUNCS_END(bpf_fs_common_kfunc_ids)
+
+static const struct btf_kfunc_id_set bpf_fs_common_kfunc_set = {
+	.owner = THIS_MODULE,
+	.set = &bpf_fs_common_kfunc_ids,
+};
+
 static int __init bpf_fs_kfuncs_init(void)
 {
 	int ret;
 
 	ret = register_btf_kfunc_id_set(BPF_PROG_TYPE_LSM, &bpf_fs_kfunc_set);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_UNSPEC, &bpf_fs_common_kfunc_set);
 	if (ret || !IS_ENABLED(CONFIG_BINFMT_MISC_BPF))
 		return ret;
 	return register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,

pw-bot: cr
