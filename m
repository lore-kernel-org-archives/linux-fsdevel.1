Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170521;
	b=Uh+xo4+BGdS5GUqR3ovIZsotC2/tjZSb6rwxVLNzvRYWt8FaxPfPbqOsJ5mszsr4BOiD
	 JHX7g/LzLt8ykTJ4ZNivLWOjq58tD3/rF/PABEVWrZJdjZltmKIfg8CMmnK+bUirC2gtO
	 E/uvahbyqjm6w93T2bTFhiRqWsrzGugSJhShiHOnW2RWcj8fVE5kKmt7krbxFSaGCXQfc
	 LRa5K0KsYDI+X9kFR1w/63jl/Ho/R8gr5obRNE023bASYlxsTHMhShtimtZjLk8RRo6rj
	 fox33E6bzOIiLJEL5DdfbCmMFlHYpVJ591zmwq7fLvlBS9gVc+pwo8XTd+xcNOC3j+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
	b=zAQ3WQc5V178aIm86XZcX1jyuCaKZIW/ysDE3EXVhK0H6/QUr7xcmqm0mL2nU+ml4GPw
	 dCOC/TT6k7zb6WN5LlZux1F8bzkIGHmKihJKzVAohWlvlRFLsOAPmRvuBwr8SMbREMxTj
	 8/Zrsu0UsO2C4UBplLOKKDOyiTi+fzwFJsS3mnsWIrIb91+nckAqB/sW0nB9Dk92Ehxe8
	 zC93M1B0ohtVNppCJt7q2fEJipsbpF8p2La2EH84EFflLe3YVddtG5urtahfqSctgNJPJ
	 6Pb1lgXK7UGH/hqqH0CXWFRaPO1zeZa9EvIAckzoRoHmwOONGlO0nCAtrNn6oMSipgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TiS643o0;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028B7606A325
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 00:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TiS643o0
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so8041760eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 16:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170520; x=1796775320; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
        b=TiS643o0viupSzlpv2a/WDFWg9JeTox2viSWaCLwvuynWPiiGDW19A3VajU0I0FUCG
         hrREgQqYwUEK7SpewI2XiUTLSWbn9HpWdmctCnxstm3eLjC+9UjV6Ixzp6TrFZWUPJWW
         GCxgk8m2/5+gW7DgR4ADRAycyS61RXUbUQ4n4fbs0aHH9ReQ1PvFD08+t/3EcS16S+Sc
         88mJWTneXz5OvYZGNspx72GUumX6En8NBcUdf23TQH2MPM0TjPIEidN9ob10NK/bVjr8
         9sODO/oZ5K1IWJD6NESvos49gJcJqAR9HSaTdC8Vt0efyNp2fpbqHJk2olyoF2yM01jJ
         zxlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170520; x=1796775320;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
        b=QsF9HLNwgXJc0mtLYve5F5PRXHHe2AqJRmyW7Kx+dw0iJMzjz05PqgPShUcVRRX+4W
         GZrOz4KbGbNQ08G65bg6PpeGBQfRjZ54qH97w7quzybWwy3J5jbLUaSP9NRwkwc/Fb5I
         ztsqjAoBYD+9gwPS6NS9KTAq0KCd2Dv77lSKLgbaMudGGjJNbOgEMtbD9uUvyThmsD4Z
         bzeiIzpSZZcufjLjDA/ToGkog+NkrJ2n0aqr5OeErK2MBAB6ZysNJ5rD5Tx+1IPgLdcw
         6gBvneg0lEhoikGah9k/rNOQ3egdLStm0KpTPGlKi3N0n8qcNsDfYbLVBdxjEbbN0LUI
         gUeA==
X-Forwarded-Encrypted: i=1; AL+hErE52PzmiI2tphUhTvTmaRDmRs2VZhlDcOR90Af8PSowEz2PFRP12OOhy85ZsPfcYSMzvLLegoCx+C/MvPlF@vger.kernel.org
X-Gm-Message-State: APuU4Z+uvffMKcqfTbuHpHtSyiWtWkgLw1JilKgHm+mphnqQ6eAJxABz
	e3eqKZf+Qs+8fWsIAnY2xZ7RmLXXQ1lQC0FEJtWHN21LO4pqEm8LKYY/FkIszh9mcoCPIyEYE6q
	xVwcLhQdK4R917w==
X-Received: from dlar3.prod.google.com ([2002:a05:701b:21c3:b0:1b5:5c81:f3f7])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:4181:b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1b5568abf0bmr51221293c88.4.1796170519327;
 Tue, 01 Dec 2026 16:15:19 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:42 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-13-wusamuel@google.com>
Subject: [PATCH bpf-next v4 01/10] Documentation: ioctl-number: Add
 PROCFS_IOCTL_MAGIC range 0x10-0x11
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

PAGEMAP_SCAN (0x10) and PROCMAP_QUERY (0x11) use PROCFS_IOCTL_MAGIC.
ext4 uses the same numbers on other files, so mark the row as a
conflict.

Suggested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/userspace-api/ioctl/ioctl-number.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..fbc3537fc9ee 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -248,6 +248,7 @@ Code  Seq#    Include File                                             Comments
 'f'   00-0F  fs/ext4/ext4.h                                            conflict!
 'f'   00-0F  linux/fs.h                                                conflict!
 'f'   00-0F  fs/ocfs2/ocfs2_fs.h                                       conflict!
+'f'   10-11  linux/fs.h                                                conflict! procfs ioctls (PROCFS_IOCTL_MAGIC)
 'f'   13-27  linux/fscrypt.h
 'f'   81-8F  linux/fsverity.h
 'g'   00-0F  linux/usb/gadgetfs.h
-- 
2.56.1.911.g883d8bcb20-goog

