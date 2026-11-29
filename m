Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992854;
	b=XArVRp/CtexHFylznQSYqVtb2FlYwKFPdMO7mzCkmJjxAFV9RFXJ7Qd0glydTeFzLJpb
	 FmBfq+JdBR8D1n6R5jwJdMTswRa7CLgiDCYu29/y6yLmfboJKmikX6k+SFgB7KJGbFcUz
	 rX2lYqljHZxiUeUjWDXV0cza6g14pdNWB94Aks3IcE71nDo4LWBY6UUR8+Uy6Lx0cRYVx
	 YHY+21/EzwdwFxB/JET8PXqlAGpBw8z82V5Y6B6qoKlbdEmhpcCmqLP2ED6f6qZlanzWJ
	 3VLGBZSDGgFNLb3qK56SG039Xp2GGHPz3RoDkk/G+/XSn9foxgOcBEhD2UAQ09yYGTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
	b=dXKJdx/0bMiP46wmOF2IVdJNEbhtJs+egxOMRn4JI4h6lM8xL8jBMIVPo1h1oDT96SZu
	 iooPH25o3+NoxcKA+3zSlM1xUoN0KDWZEI/fc0U7Sj4O2BaZBmWcogSVJP1kPrMnmmfEj
	 opy8P6v13gjBrD9w0TsLFiTsqkfbPw1zIP5vaIE+OQsKhqABMVT0BBUPs8WtwroPfl6CT
	 RqKJlG8d3blOS1RKaRa+CFjERbTp21fklCLAyctnr7QzTruM0XkrNlZ83Ur8SarMedyDs
	 RgzvjZC46d5QZqMQ5ykczqZQhU9YoRw+Ho2IhBP15zAkSPHiW+iLYawLHnyQB81Ihpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZ9O2CXT;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3062B606A327
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 22:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3062B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZ9O2CXT
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so65784235e9.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 14:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795992852; x=1796597652; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
        b=BZ9O2CXT+iaKtnkcOotg+4cRm1WnyuBo46FGPjldaVfmyHNkkhM37OyCDHm0FrxUU4
         wkpuymtVaTAHF3Q+yK6aiG7RTn+c73XIvVPWL7TTmJbbaswrxHKW04N74x2Pt5HypFBp
         PISRaPFufT3p7OPpj1x/8nyEIHEw64xfpQFXqzhzwL2MoCz/kXDb3Det/sbMx6OWvQTJ
         ghRVRnhHVkuy+ScsMY5uBgvf/N6uKYgVfrMHgg5+22i0h6axEHjjJfx+/SB4VILHOImD
         mU9bvVpOuQV+xlYX/M8CiuOKLSAoH1isiw6hV19wwjOCHdz+kZ9lUFq7e+kC2rgKKeAX
         vO0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795992852; x=1796597652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
        b=0j3VQzg165GyL5A+A6g4zjP7ri2dAR/RW8YGj7KcH8FKOpY644kxJ5WZIw9u2cDSmj
         KmV0GyLuR1F/1os2/sGTW0wzgL9In4nLPaxL7kKINJbmo3fxUJirHfuPKbUv7ZJXZLO+
         zMUqyfAacU8S8o1cv5NRlUoVCMX7Gj1/aatwhPaR0WOihtxaUJz+nrJDb1LE9oqUAFO6
         9bIB76/Sdhu9b7Cvc0nSj65qYaM9UhVvvJ4tPgXprovV+WhJnOmq6B8cuXavEvPlx2O7
         LFpdzcIXidI1Di8QVvOwI7XPPNK+0YfP9ABmechn23L76KQqF7Itc7sfbGN1zibki3fn
         qo3w==
X-Forwarded-Encrypted: i=1; AL+hErHpNJzaEQMtKrxdHBYr+f1y+5C4I/2HGwQiRftX4jDwCTQR9AJGLdVTiL+aP4Z6ON9JSjSUbSG+eQPAkVlF@vger.kernel.org
X-Gm-Message-State: APuU4Z8/5jNaTFD5EqgqhEc/GvjGtvj0unORhLP0WZ6it6J+iah60gtm
	ofSRpAqNHHJygA4GJ/aoxCzfxUm/N/5lZueoMcrgEnxr8w3IHzqEE+9v
X-Gm-Gg: AZFdTZcDetFG3XIjxVrStUTinMPS3wjDfFwCo+uOkEiMTzR7zELJ3QkJmaKItMEmCAX
	n7Ir7wKlAv4W2AT0VtiHL2StuMDvDaSkTIrJDAgZpl9DyXIHgp61jtmHXhAFNoEJ+jgxzo0hLAy
	PFZ6MxuY7rgAeK7P8DdypLIBSV638fx5OlENzu2a3tQO6u3QkURO9AVB7XafYNTUn3hbxuA80xu
	+bxTiJJ+nGczB2QAoDE35zNaaTR6rYYPcuyErjvKh3EdI74vrpJg6vUDxDl428cArDymw2FNiu3
	AvqlU4PXG2Kex4qPNniw8UiIMJ3+pyD0vyx/rcb0Kz8il0M3rCAouYDH/hsXlXptZmt8kmyJ089
	d8fvS8hf6D1hOWUqQGU5A34amFaLfI4wy0B1lEjS3d/hJn2GcPL1eciWHxeIvc0JMOmEzFnuo4l
	/Usrzm99qUUAWsvk5se6GDA68CkSQb/ZH0Z00aUZXvlrfszZlLeW72cfVzDUwxYq94jQqFptM0K
	zO6Ch7vVUrZu1jfpuLAe/rrHsVHdikGPDwWDZm6d3i6HzqABD6dZ1LDRFtxBjvarwMRlYOF9O4X
	15zpTAg147Prq83evMlazuEB0phYfA1PW8lrmaigBdr3VVvZv17bGCKjgqax3/nMbizyTXELa+U
	13hqPp0dsNEtUfX7bofZP28xDjuf6ewjkOUYHEvsfywCHfpCMXxf9NvCFFoJnZwH+oAVC5nom89
	XIcBVGNY3ueOFW1JsLvdTUprrBwfQUJg==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr670657395e9.22.1795992852270;
        Sun, 29 Nov 2026 14:54:12 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-a047-bb01-803a-be9e-8fb5-20e9.310.pool.telefonica.de. [2a02:3100:a047:bb01:803a:be9e:8fb5:20e9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm61855325e9.1.2026.11.29.14.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:54:11 -0800 (PST)
Date: Sun, 29 Nov 2026 23:54:10 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	peterz@infradead.org, linux-kernel@vger.kernel.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org, shuah@kernel.org, 
	kees@kernel.org, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, 
	oleg@redhat.com, bestswngs@gmail.com, xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Dominik Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and
 affinity
Message-ID: <awyrCYBrJS-CuBE8@gmail.com>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <87bj79s11m.ffs@fw13>
 <20261128192202.93895-1-kmehltretter@gmail.com>
 <875wxgshou.ffs@fw13>
 <8733sjs408.ffs@fw13>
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
In-Reply-To: <8733sjs408.ffs@fw13>

On Sun, Nov 29, 2026 at 10:48:39PM +0100, Thomas Gleixner wrote:
> +	/*
> +	 * Remove the task from the MM CID management which is associated to the
> +	 * original MM. This is done here to avoid leaving and rejoining the MM
> +	 * CID management _before_ all threads of the the process have been
> +	 * terrminated. Doing it here guarantees that the MM has only the
> +	 * current task left.
> +	 *

vfork() and CLONE_VM without CLONE_THREAD breaks that assumption:
de_thread() only terminates threads in the same thread group, not other
tasks sharing the MM.

When execve() fails in a CLONE_VM child before the MM switch,
sched_mm_cid_cleanup_execve() modifies the shared MM locklessly while
the parent's threads are still active. Allocation-failure injection on
x86 KVM hits:

  WARNING: kernel/sched/core.c:11198 at sched_mm_cid_after_execve+0x309/0x3a0

Could both hooks move into exec_mmap() instead?

Leave the old MM after mm_exit_exec_release() and join the new one after
mmap_read_unlock(). The only failures in between are killable lock
waits, which require a pending SIGKILL, so the old MM never needs to be
rejoined. This removes new_mm and sched_mm_cid_cleanup_execve(), and
avoids holding the locks across irq_work_sync() and cancel_work_sync().

Thanks,
Karl
---
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -857,6 +857,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 	old_mm = current->mm;
 	/* Clean up futexes and release the mm */
 	mm_exit_exec_release(tsk, old_mm);
+	sched_mm_cid_before_execve(tsk);
 
 	ret = down_write_killable(&tsk->signal->exec_update_lock);
 	if (ret)
@@ -909,6 +910,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 		mmdrop_lazy_tlb(active_mm);
 	}
 	futex_exec_done(tsk);
+	sched_mm_cid_after_execve(tsk);
 	return 0;
 }
 
@@ -1853,7 +1855,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	 */
 	check_unsafe_exec(bprm);
 	current->in_execve = 1;
-	sched_mm_cid_before_execve(current);
 
 	sched_exec();
 
@@ -1866,7 +1867,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (retval < 0)
 		goto out;
 
-	sched_mm_cid_after_execve(current);
 	rseq_execve(current);
 	/* execve succeeded */
 	current->in_execve = 0;
@@ -1885,7 +1885,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (bprm->point_of_no_return && !fatal_signal_pending(current))
 		force_fatal_sig(SIGSEGV);
 
-	sched_mm_cid_after_execve(current);
 	rseq_force_update();
 	current->in_execve = 0;
 
