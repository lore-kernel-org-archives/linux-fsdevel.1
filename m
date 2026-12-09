Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851611;
	b=ZNn+J2ChqyGDAQX3upJ1s/9jbhfoSD0saAGwoaZnb1G/QIFHYKKZax/8CqqRMGMXFAAg
	 +2fYBIbd9wB4DTNjFsB10SufbLGPqhX3BaB3Xmmv93CE3RMuf6tedY2rpVd1NqOCPnJx+
	 jaiu4VzXuNMBhCS5hqQiKpfRPdrBfvyg7+B1ssvBYVEOs0A0uoaBa0ugcAOx2wptIYUZW
	 SoE8H5XMUT6LbVosRQftGLopD7SmtwPRjunwZyxXET+jrEm5PhNRCo9rRZO8oFSy8Tjpv
	 Gmfyy/zIVq+jB3eEXk1XhtwYH8kgRr5z0Pf5npF52ee8lGGzSBV0fgEUkH7sHQ0ThfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
	b=spXqDrP6PUegFYg+cBvCiHzbMRJMzBubWCGKP8bN5KP/c3uiZhsmcOwQ9ZX3bTAF17QB
	 jicDm5rhTlBcY5oW+evc/BXemu0ajL0YAeUPfsO4LFIvHVSK3VmEe2qj/efMF+qntWvP+
	 aleOYfjRfyPTMBvvqqaayQAT4yeVBbnMl8hyg+veaS2Hqub3LdU44MyWxUUAM/PS7vbLh
	 u9jHjG8q1iRIkc++h49w+hdR/ZjYVRaxSasqfZ9PSaenQtih8LO+C/8Fv4yjw9vzqlQxk
	 JD57hKX1PUWah5qYS6WX9RuBvnik4sLciFSjBNK9qBAmNcwSc/Te4AwqVKtuat9JsVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c+qLVruz;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B1D606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 21:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c+qLVruz
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b503e2a87bso15450527b3.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 13:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796851610; x=1797456410; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
        b=c+qLVruzN7zrqh3fNk5EsVVhkDe2P7D9jtuO2Qk2E4ZuI6weyhMX3Ccr3fbnS4Iie+
         cOX99hbcum0w2ciiA/nnzNZMPnoRfblVGi45WJtJJivtuf9ohtw2frXlccBRww3exNWX
         zlGpMMKpp6WnCGgSFJjNKc9Bp0KPL0TmwweEM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851610; x=1797456410;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
        b=jchWT6tCkQWlki+IyhosN9HC55CNKaXrdJvJszoNhdCsP3IG+ZlqzXBcl3jyvswjEP
         GQgVuvbj5K9+vL/rncLchChf6OSUwR8IHjMOA7avrGkIxkMSYgwEMIqGAHoI3geFULOQ
         D6pNb0RudNKD0PjKR7G7CPa5huHlGygRj9KCpV93mDrMMn+H/VJjnYS2Jjqq739hP8TL
         i+EY6XShEklW02ypeaT0i+1vi2374phji5wkxj1EQVRmp1TG2Dq3JWmDjjr449YJpctr
         A7oDn06Nxr8ieuAjCkka2NoG+LzD65gNkcbz8+lMtI2g88/1Fej8Tv59HjxRg9ZLjXF9
         hwjQ==
X-Forwarded-Encrypted: i=1; AL+hErFDoa/uOYTU/ETpDaOrGgiZ3a2lmWs7XeulAf1CPNN2Om6oftSsww5ysCZSQMUhCw7AYY0iCbotLKypMJzy@vger.kernel.org
X-Gm-Message-State: APuU4Z+o9iICIdUbkGaTssRnWhIKgGdCSZwE6havL8jqFeoJQxmUUnrw
	SufJalU5CB/5o0NQwhfNi5G2dt+Yu7xgHEawTmVOYIVbs9zuCNFWjnl7Q1CMvCgU8kY=
X-Gm-Gg: AZFdTZd+wWaWwviPoDkEfEGCc4EPa1ELGA9eLffad3wKnBI9XmiUACRDRvaiU/ONUKv
	sXvjZeRQA5pkyDjbNsyt9qPGrNx0kK/wEYOX6SBdssegevCxQ2V4jT/H/B85q8BT7f0nDCiVNtE
	HmdOfY+BtPfK3VsXhtzJLKaPEasxK3XrrdqhusQ+OThU384GjUzTExeRxS0DfKzyfABOqOUYW+v
	JlqjNn/Mqjh/DZLJdObDvEqEbmY0GjgEg6Z0X0bvM9YvCUeeuhPNShch//t3FXRKsO8EEmuLdso
	XaLfeKQahDuiO9QEzvdLlzFmDokV/qscix23/7tPTzoatwNDjS93XNOvdJLYqqC/Q2zpZBGeLbN
	rn4tG31JUo288gJJ28wyOJRacZGQf3gf2wgaQKD0XC6ugfqFVN7LaK/YN25qWCTJoLLTG6TD37n
	CSypYSGIQB5jOw7cwS6FnccIf5IH02WK0d1vbMzHCr3jt+Ui/vZojBkXjPUHGmVJquDYDOFY4gQ
	/tJG0tclAf09AktVkpAqtqK0SpYFGue+/07R2iN6H+6JYFcd24C/GqPEjMqdAUMTIKVX7JI+guE
	KdvVmRd7g9mI1/VTWifuIC+HrCTLMI+Aey+OJ8MbDeaU0rTqcUuMLQIFIkL1TP4Nu8BXuB+gH6X
	RueU7TxgF+6+X2K9BZpiUMWZ7DginKszYsayMs3zjRDyMkVectVAr7Hm8mCnfPvva7tIkSydofO
	JX3vhMHVaHMq/PwFB4VL60ZYis7+GpRJCftJLuQoz18qKczC2ZnK1H1Qs1myHaepWGwYSSa0+ev
	dm70w0Pll/Ii5ow8zgo
X-Received: by 2002:a05:690c:92:b0:8b4:d584:6182 with SMTP id 00721157ae682-8b735b7a6d4mr21740897b3.41.1796851610369;
        Wed, 09 Dec 2026 13:26:50 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bfbd7sm15472897b3.29.2026.12.09.13.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:26:49 -0800 (PST)
Date: Wed, 09 Dec 2026 16:26:48 -0500
Message-ID: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] docs: filesystems: proc: Document the nbcon flag in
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
    kernel-team@meta.com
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

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..7286f02369e4 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
 /dev/console, you may simply look into the file /proc/consoles::
 
   > cat /proc/consoles
-  tty0                 -WU (ECp)       4:7
-  ttyS0                -W- (Ep)        4:64
+  ttyS0                -W- (EC N  a)    4:64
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

base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

