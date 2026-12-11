Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014059;
	b=wsKLSSthhR48oTmtz+jtrYwZndgTAaFy+264y5DOmH5J4UAAPJnvZ8as/LxjSGjzqlJY
	 IPkjnpWCh2pR83ouDDiQmO3/JU7ucMG+d2boOJzelSIkZnY5btqzIkqLDMVRAq+q4Rltx
	 yOQniRhoBVKmR4FKpmeSIKwqc+bcjDPsquI6xYRM2/d95sYfUa6UOzJl7h2f7gVd5sSaD
	 vXd3oQeGQDCHsZR98lVYmgjOae3syX/5cz13s71cZMJqELD/AOy0MnZXwDrty4BD4ZCa7
	 rJKd2ypIexAzWEwB3jSv2qjKe1yJRLPly+J9PnQCXBQQA23AQVHO7mxcoqRHOw/NL0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
	b=Ts+k/now/mg8GUViR1NAhLOCNehRLpjAW6iKbPT/fzfXCLHOL6wDyqyv/k6gtqC4LIvC
	 arv61jijRTaQTbWWU7/r4SjIt+h96jd3ewoJCKl5W4DdYlLnZ/GDSy/jzJNQtGJkSwmQF
	 /56kZjtbkV7hHc2ktQK4ip2lH1wVmXuDwSIKwVUpSMBVySBPwP2feMqDhek/Z6ZtzX2fp
	 9FaISVe9rghi8OQ95WobbGvGGmQtnvf8Uo2w07YEkFAzvHFST/iBj3x0MpPxtF8LT3th5
	 E2bi5G9DhJc+EngmAVF6PxYf5p5G67Cg0rtXHlmnQR3680457q0pb5bOWBLQPZv28Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f0Nlzr34;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411F2606A33E
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 18:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411F2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f0Nlzr34
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d543b6b6so8567897b3.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014058; x=1797618858; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
        b=f0Nlzr34jE+BOHua1tGnOIhKqJyXxO6eillnXYuu4WvTXWg1O7CeD6GVPpDGwDf/+K
         m+f8UQNIGu8QWb4/mCDH5Blw8/U7ng8vcanLiOu1V42jK9+RlvPhmIRdop6vXc6Edwxa
         p7qbC9bcXtwmtTb67m2Ggm+R3bUp5x5V5/Z6o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014058; x=1797618858;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
        b=zzKATe9x9D8dDMf8B3dT2Wf9XLj2RBvmGI/+karK9wQVVsnTM74NDicDEbWTAlr99f
         d/L5ap9qkDClUFLeV/XILwR5qKHZubDkbzxvne9WtJ0oIcc00HWg6OvzHyP116oR1hhN
         0t7EERvOV9vc9DcGEhERvMCEPwn+bxQboAtDWfrj0cy6wwPsH65xbM7Qf/+NBH+Lim7b
         v+e96thIEEauUM07UMpFimv/zgwUASVxvk6EXA6s90G9KSMRyQg43AtVy1b0YwvD4F5R
         MYH0crPy1xkiPRBwPmbXrysuUFc6rHmExkH1uLlJv+6rxLqaKuweLfQd5KG4v7J1zL8V
         WZSg==
X-Forwarded-Encrypted: i=1; AL+hErE+fymwePhQExPRLgIMS4qGSTm3OxRxuFsbdMp/ysEEGyUzkkl7jG+8UZSNnHIvP6aLbQktCAWrBDpmtb+4@vger.kernel.org
X-Gm-Message-State: AB4q+uHs/HA12/YHxIdPZkaIiz9iGwNIXfKvOAK1EK7rgrwa8P4EnMoM
	MjLFk8+lRGehl2rGIXyKyctPW8y3QLwe/B8V4x8AQnYxzExvnx/nikwVcUIseI5rjNM=
X-Gm-Gg: AZFdTZdII66cnXaEyc+NJk93FuoKDDFIwHJfTnujqpTCBOpsbSWiW4z1O5aTCakXCXP
	3sBYctq/OY3t7JHmYt1y5xW2mbX7J8b4bSKKQtZzORI2RL6Ns+3S3QqndMu4w3+wmxlKeECt79g
	5kaLKUkmVDcyMctQyLGpZJcEsrKTXQbxCRH0I2GniXztNLNGRSMx407kMNLqcn3oxh/PT1kpTEt
	9c4rNdUIe9XUAdstgOOvUd/dc/ztBHnEPuf5kAWfjbQ9+SClsfHO/ByFCgGLE/rTXh9yBB9KiEQ
	mBXKbNqO0UNpXbZ/Sr6wobqxvG6QkFStNlo3TeWojRlVkWy+kMjUjZ6FH+H1de5I8995WsKNQuZ
	B8oaa9TvQ0gr7w8BB3iG32FakwA1zDkKvKv64wm/I/d8iaOhu2EwCGt/8p584q5TH0c17QzpMbq
	DBqS7nMGPhrb2HNToKatSP4QEC2SSzB2/9Fv2fbFVIFDqGSRm3+AyovwGWvSETTCnBg39hDlchR
	N1zqM3CcXiW9HxuBqfCh/BtsNFkK3hxta7Fr+591hmmc28TWe463IUeTHxAXD/hFUsyro3FivWf
	EX3+kNN4X27NgsyOXxi3vFbnboDCDhYReiIADXtcBCZUwd17xyT+G6j/n/3SNJ/wF3rOZhlIqKj
	G4VwPICnptZTv+TUAfpLFsGBIglBXJD3x1fBwGORDkLtrbkppU9ecq2z+HplFoCTEGxvZ1NvTo2
	ybIt2+kEl/zaOzSWheBIJSaFGN2yqG3GyC/BZBFBfgSYYy+TWDwpARbXQjhCmfOraQJrWOij/eo
	Xe2A5lExdkDNkNzPBkEFhOALab1nc/BuVXBEzXM
X-Received: by 2002:a05:690c:85:b0:8b1:3707:86a7 with SMTP id 00721157ae682-8b75eb0b915mr21353187b3.83.1797014058138;
        Fri, 11 Dec 2026 10:34:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1ca10sm13803287b3.44.2026.12.11.10.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:17 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:16 -0500
Message-ID: <503f061c416eb822b051dc2e8607954970c8c6e7.1797013080.git.chris@chrisdown.name>
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>
References: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Since commit c83a20662dd0 ("proc: Add nbcon support for
/proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
console, but the table in proc.rst was never updated. Let's do so.

The example output also never showed the spaces for unset flags, so
replace it with what a current kernel booted with "console=tty0
console=ttyS0" shows.

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Petr Mladek <pmladek@suse.com>
Reviewed-by: John Ogness <john.ogness@linutronix.de>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..1afa607a2152 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
 /dev/console, you may simply look into the file /proc/consoles::
 
   > cat /proc/consoles
-  tty0                 -WU (ECp)       4:7
-  ttyS0                -W- (Ep)        4:64
+  ttyS0                -W- (EC Np a)    4:64
+  tty0                 -WU (E   p  )    4:1
 
 The columns are:
 
@@ -1685,6 +1685,7 @@ The columns are:
 | flags              | * E = it is enabled                                   |
 |                    | * C = it is preferred console                         |
 |                    | * B = it is primary boot console                      |
+|                    | * N = it is an nbcon console                          |
 |                    | * p = it is used for printk buffer                    |
 |                    | * b = it is not a TTY but a Braille device            |
 |                    | * a = it is safe to use when cpu is offline           |
-- 
2.56.1

