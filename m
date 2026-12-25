Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175509;
	b=wNzOJ70FK9EdAsO8dUHX+HXqlEiM55npJcEWgEZFdYHOUUnbQ2pqLbq9bD032PR/jEL+
	 T8Tx4Uvst9452mzic9lh2/eLuUjBOo8b/zgS56tMKLyM6QchhE/EJFwcBaKk5OwHOLTr9
	 C4o5+eT78W2eECnufRx9GWWusAUwwjD/YHJKbWirOcGgWz9gmU20QpXbEnyn778rcZfdl
	 1uA1MNjXnAk0MEdaEeO9i39CkIq6CUNUs7W0eldwtxZhyjJ7IjNy5Berx7v7HceAs2aIz
	 5P/pyeU2ulmMSSvsSEybq4WmxTnvLqOeAo9HE+Y/65NiQM3Q76zqFmYA4bRTiK1b4EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175509;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/sq1hPGKEIxrxFpPvdr/ew1jWNfVVI+w5c57AVE5X+w=;
	b=uXCKEV/Z7uJPnkcP9E41PD/ycNvon2cxH1Kd7RiT+GRQfdRR9hNBjIwgJcZ8azeknPW3
	 tmHTL1URXeIgPla4ICHtRO7HDj1kdSq62v11c+exOzr1SDff2w8u5VfuR4vkbQjK7+Mn6
	 V18QdwZ+CuEpdQBxyUZxWAEkgXs+o9YfexTzOw01DeUSPn93/RJ+kP+OHrIUqBX46j5XA
	 ByLF5rJMjny8Xt9rHhpUuy6CDRgHmtQhzhlpEIhQkC51/0sCJ1+W+chUFwG8f5JJDNKcx
	 34BzpaO0jXxhIzP2+cY4CXVMPpXRUCLEIfceGbkSq8lbYRtpu6gTzDeDTcWoXEtXU4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=nYVwsuqh;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36179606A31A;
	Fri, 25 Dec 2026 05:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36179606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=nYVwsuqh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=/sq1hPGKEIxrxFpPvdr/ew1jWNfVVI+w5c57AVE5X+w=;
	b=nYVwsuqh9DOQ6mosZSQNkRdzGH9xV6FWt+IS2fO+rzFMvxDGOC/IcO76VVLtFO
	UznHt2LjkEmBfKoa8Kywv0+OfO6sKJd93iiPWKJTyG67lm55BMlXt6+McNQimAbK
	wTU7zM7Hp1YtA1BEMmQA8L5dlKJ9JzFua0SN7gpX5dWcU=
Received: from [127.0.1.1] (unknown [114.214.189.190])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0cA+y1rEjCaAQ--.3610S2;
	Fri, 25 Dec 2026 13:11:28 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Kees Cook <kees@kernel.org>
Cc: Tony Luck <tony.luck@intel.com>,
 Guilherme G. Piccoli <gpiccoli@igalia.com>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] pstore/ram: refuse zones overlapping the initrd
Date: Fri, 25 Dec 2026 13:11:28 +0800
Message-ID: <179817548819.2753143.2141894663996874486@mail.ustc.edu.cn>
In-Reply-To: <20261116040049.434247-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgA3w0cA+y1rEjCaAQ--.3610S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uw4xJFy5ArWrGw1fGFW3KFg_yoW8Gr18pF
	ZrtFyYvr4DJa4rAw48Gr4Iqw1Fy3yfCay5XFyUGryUAa45GF1xArW2ga13uryUCrsag3Wj
	vFsIg3ZrZF4qyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkEb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02Av
	z4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07bOcT
	dUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARELB2ssWadj6QBGsp

Hello Kees,

A second and last ping on this series.  The thread has four messages, all
from me, and no reply; I will drop it after this one unless someone wants
it.

The state is unchanged: initrd_phys_range() is not in linux-next and
fs/pstore/ram.c has no initrd handling.  I refreshed the two patches
onto current master; the diff is unchanged, only initrd.h context moved.

I am adding linux-fsdevel and the VFS maintainers this time, because 1/2
touches init/initramfs.c; they were missing from the original posting.

The three questions from my first ping are still the ones I would like
answered:

- Layer: the check lives in the ramoops probe because that is where the
  zone becomes dangerous.  If you would prefer it at the memblock or
  reservation level instead, I will move it.

- Cc: stable: I left it out, because it needs a bootloader and a device
  tree that disagree about memory.  Say the word if it belongs there.

- Limitation: a module loaded after the initrd is gone cannot see the
  overlap and gets no protection.  This is documented in the code; if you
  would rather refuse that configuration outright, I can do that instead.

Happy to resend as v2 with whatever you ask for.

(AI-assisted; I wrote the patches, built the kernel and reproduced the
failure on the hardware.  The decision to post is mine.)

Best regards,
Qianhui Xu

