Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756005;
	b=ORtnH0M8GtSDrloVNDFQnYwBT2MZq6g+qLzz6hdh/bsi4gRn7vgDy4dLr6s8lVGCQ2go
	 nDKAhFSYZKi8lmBjxsqEan4xW5+sErm7yiBrUUrHCffVMqaIvObbqaFbKDKYbfi5jkypD
	 MiIFPlKlmt/hn3TFNVH1dvSUeMIHPxTkidiiJj/4JOwxU+HMuGoR5r1FTdwn1o9ac5GMz
	 JQgDZcPpRnKgquc7q3invUF+4o2ggMbKccfpeTDaTBbA8x01crdQ7qCMyThDMBb3Ooavs
	 Bqt+JPWCuRC8jqxUWZZ+pQ8dD1cA1ww8BVoGF9cY9hi8XieW2vwSf9br9WSxQqJA7kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
	b=1tR6uz+2Z7aws+UawoOy7iiu75Vvj968550iRikklu6/XnFZ0pb9ob1dOf5slP3OCKKX
	 mx4fTSIGHSfeSIrNX7g40C+0BqoFHOmGsXNe7ZfFOntCyMuSD9fH2LiL54shuANHRwIWH
	 FQCuvn6xnbUbAGiIsELADxm/hreAx41iOGa7cJPLWdDj4Yuqrmxdlig0L/ygh1a8eq1gn
	 Hgc9j4cVANR6OjbSWFeXOL9otGWAwlPw0zYMTr8qDZ5/rr5XxBlznVQp2AGfaseUdUCyc
	 rmxuVyQgOi6CPgT7+gvRIXFBGRV2mj6K4uTo7GwyDekR2AHYmTjisSbfiLxRe0CpHAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD7o2Yh4;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6EC606A687
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6EC606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD7o2Yh4
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-734e9f2ab98so4949446eaf.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 14:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798756003; x=1799360803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
        b=aD7o2Yh49FeGy2bSG9znSNAtz7z20pURqmYBBxcoLzFqxaORpCChn/4SNDFAIm/zSM
         /mTFY818xBnJrzL11OHNGtRXcFZ3zPnNBtdHU1tY6pDosxY7HIVeH56FCmev+bpl9DU+
         jmXwHjtFbEYH3SlqDjV+OSxqv0RsSEutBHbF048MfzOdTeHr5ijOC4hv3DfqBHBr1wQx
         PV41flhcWDfIdXSPgGLSGMTAzlJUzLTPaq4G2E/FPlR70ocMvmPuS5PjUySkE/YfCR8s
         F5XuqH3t2FJ0nYXLxDl8igl9/8j5jN6O7AHiNxu+k8dx7KMPySCopzOYuZwdo9UiYvov
         n1Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798756003; x=1799360803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
        b=vairq9O2uWtxyQdBLFkEBkLRf0MINHT0x/h/oGe4cXMDz3tdnMVRjaKZxPV2E8Wo5s
         3Jm5EDsEXPRrPqM5daoX5pQb/nIMtJH7eB0R+b62z3BazAIQcKSXyyVCCKxbB8FPOkvn
         iyxAVZf919hMagB5Exb6wD5gWe6SQCFMt3/vxWn4z/Wv4F0rQ39Oj5ZiKaQDuOYbcGJo
         Bf5RTYjV45zu/gi5OAqolJdmNJN5yxoC69hzoxWfaWShfZpcuGt2NHwYbEklWuLVrPiP
         SrCtizRZavJLPyIj6Y5/X1Z+yrjOzd/4RENLpUxuZt/LdOG0IVwbzve/g1j0Zw2EK97T
         QZ9Q==
X-Forwarded-Encrypted: i=1; AL+hErHmbI8pIEbYsvtYp9cOBS5lFDOL713OWKbdZ5sKaVLAwywTJexvgo91w+0Atym0/p7Ehr8MQdhYfFUL/KwP@vger.kernel.org
X-Gm-Message-State: AB4q+uFKjU8F5GOE8GrEd8tdktL1emMn32MV/GUYL0OPpTpnD0bvNmWC
	gKlsppKE9m3iB08jj7JnJVh7CtFoiiNGYnmBNEuB6EdPcs4nALqxSAv7
X-Gm-Gg: AZFdTZdK6AVIZ8790Wmao9OZmRhA0OlWA4xG7kSBEfwq7ZoiFCIjoQqllaCF12ZbDsi
	F0joodcJeD84zdD3kJX1kRed3k5otCfcvUgn96orggKeoLsddWrvutptrBPtnSsOYQfkPBBgmUv
	dHLuJAuO/2ri+I408I1iQNBYqkF0wjh4Ld9gHa8o0MkEFCSHfgXILisfygxrWNm3c1haHU0VcVO
	XvWNNb2Mk9z0+s7MpN62GCYTdEAGPTOkpzDpKfzWW2uu/XT3QL1n0QRL/o2ttr3sOxTKcthCuRl
	PR9AoiE7vf/K49SjkRCh8CCptgdbSXFcts7piyK6jHWwycy36reGgHQYsCnDAZ9SecRtS/XALsq
	hUFkh0CGbly+3tLRPfu3Hq46C1hL96YVB35T7BHspoJ3gwZyDh+R1mrzyKhdn1SaOxUXv1Bdsyk
	ChZdzNjWcxIKRHZuKuNKxoWOAOPB/5YMS54EnYIVvtZmWets+ysjjZz3GZS1NaBb09vfH+YGiHZ
	mu5hn3Avgfl7tUNUXTiHQm4x4wvGPII7FGPo/m/ER+oGCrlUedP5Wj0KNf3005883JV8N47pVtx
	97843hOPM4NWwzvG7ITA4JZuMkkVkdQOfO5D7dCFPuzJQr3iPVWg/5IOT+PmUQzuTzfkMkijeq6
	YW/4kjk7rIoH8r6+SZQ==
X-Received: by 2002:a05:6820:201a:b0:725:897d:d877 with SMTP id 006d021491bc7-73ac7113273mr21671544eaf.71.1798756003538;
        Thu, 31 Dec 2026 14:26:43 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm26027079eaf.8.2026.12.31.14.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:26:42 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of capability check during userns creation"
Date: Thu, 31 Dec 2026 16:26:39 -0600
Message-ID: <20261231222639.161011-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
References: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 31, 2026 at 07:11:17PM +0000, Bradley Morgan wrote:
> Huh?? What does this have to do with the bug??????

Nothing, the fix is 2/2. I only reverted this because nothing uses the flag
after that.

> NAK. This will have a user later

I can drop this patch and keep the flag if preferred.

Thanks,
Danish
