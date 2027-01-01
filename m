Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805880;
	b=yEM+3RBRorlD4uMpMWo5NTbhUanMm6N7/rDPoCdFEgN7Hfq9bDmA06HclM7tIRXTgcvN
	 Q/lrU0fXkcNJ+0iVfUiaDKZlg/Yq0gAGnJOEhDz4W58wUe/3a2yMTMhVta370opsprKGF
	 xxP4zgp3mIfsTSdS/Bv8Foaf4tNFBKGGupITzVWA8g3OFZeyELdzTt3I8r1tH74w6z31q
	 LJHyvGUL0kS49bbcvZhrGAwSSf3AsGz+oRxfXUa4LAqb+LM7m6kunfHfsBnHLJsYhUGGL
	 rlSguRQ3PoEIH4lNosGLqXGDNx3R5w9k/1mJs2Mykv4EKX286xmNoZL/Fk6W4U3m8Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qn8nM4FpgpjBCuv1nzbkgxbFGN0z1ZcoWCxSq+wMga0=;
	b=a0PC+RyPgdGtA5SAtm5wsi9WO3s2LXNmxMWQYhUlhNMruDcsGrkC6+A23b+fFi8Q2vOM
	 Tv+Gmh9M/fPTgBWFk6LOTUm3z5oy+t+pFTOiNP8ME7CUstAwqZPSirENx9HzJ3QTWH008
	 sjiSc0KDQcAH2IwZTxJFqyAwPf0v6um2rA11NHO0j+FUw2E8ZtPLz7AGij1ncmg+Qk/jh
	 l87ch+Y+iBVoj4WQGDkLwUPRc1oqNEx2OVccOgM4IQR7n3ltMu2NqSDiD6l/urHwMpcHK
	 /BUaUgODtInMp2Cxyok/5XNCkPFcMuFX8Y2LnfcNRWnMk3k6tlpcoXImE1LFsR0r7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IplaLtBv;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46893606A687
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 12:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46893606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IplaLtBv
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f720af013eso57029605ad.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 04:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798805879; x=1799410679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qn8nM4FpgpjBCuv1nzbkgxbFGN0z1ZcoWCxSq+wMga0=;
        b=IplaLtBv3uL1LfQxDwfrcxQZUya4Lz+r9JEfxsvy7cHxLIjsQW6H8nZh3Pi69zM29R
         PD0+R5wLl6ewqhfofoxUVTgj3vrUbpfbJ3MuB5HVNWApleN1zc3DKwS4v1KQgKuwcDFZ
         J7aG7S7lIBn6mfCpoYlPddMup/eoibvOtrkNRGhovqmSTXY/5Rre0LP6+rMo2wYKI++C
         KfAzef6nQfzrkdfWwJuwJTUSo/LbVd1N7+lO4bZ5wMfEwSLP23SNMlR+BjracAkG2eeJ
         U4YQHT6aFMatJJNoxwVmTsTz7gxseKx78RP89pFb5N1NHUExyWCm36QrbXz2c7dX62un
         wx1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798805879; x=1799410679;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qn8nM4FpgpjBCuv1nzbkgxbFGN0z1ZcoWCxSq+wMga0=;
        b=lQN/O1EdDoE7YtwzvBld3kyHA4rPWHnqALzOGgYO80Y5IhcQHL2quqF7onL2QX54vH
         PotmUgad6C5NW7fQZvTvCywkUYXaJHY55WLAXkjqhSNNdACqMGsbWHT1p/07avF4E7e7
         7GptWusSYapJQEbjRZZvHZTD1TjYq82byew2MEWj/McboNULRoal/TNPJv0lAyKCS6tU
         H3bxIRFHkgt/+rZcurOcYWKUrtOqoZJzg9G9EfbW8g2go3ELI3ewhmHUghwRU+DI2KOO
         TrQpViUn0WnlFtLJMNFz+r7VJCGKlYfRs6XLlIQX+UMYPd8+njDRLn0s+UrQdRoPCFB0
         NQ0w==
X-Forwarded-Encrypted: i=1; AL+hErG4ldIg1oycHnWWi2t4muSf2jx+l+cPn5YgOUdyHvXKd6wRPi7gh7jjRThFwgtv/3AX+lkiuukgccXKTKeO@vger.kernel.org
X-Gm-Message-State: AB4q+uH+v0YQvYSD+WQdpeHKYCe3mw2veAe60fXJlw+4tTi9rbJaHtJJ
	19QwqlQbtyydbG5Q6qUN/0NyoPIqFIxWWIm4I+POjk2EpCzgivlgqxtYhbztZ2mX
X-Gm-Gg: AZFdTZdU9nRQ4umS4saGsLpCbOLrNb80GIp9hHXbTnJQa8UiTBmgUWdXDMve4oVfTQc
	NXLTIcLhYSaZgtHgnasw1Hdkj0yKqHytE7vxQOtWKyiy/EUZY2ojCXawxZZb/l4DvHHWn89RkcT
	8Bv8RIzPpQvZHtBTTg9LG9KFsPikO9JQlKsi215nAYkpngHLi1nkRLgLwSd3rCbb8dDKDVKw/FK
	LBLw9Y+3ApVWYfXwWuKAL6r4QXoVylNUgAw8jE8DqsbfPGfSqWpQhNALGQxCcqwPWhlu3hkuW1o
	WK/sz+Vaq7YtNHn6BlBP41h9ONesKkXC5Fv+Ul9+9N9e7flqpsRLO9xJBeTSH5C9zeJsGGEr03t
	+ZTbebgK4j25KfLWiGkVmvqsc8CSVBjQ26frWl72h25c7DQDGhKnhFfeUX491/3vqbb2YBgXw3D
	ft10Q+1OAvbPAYEA5+37oR3SrT8lMQmdQgc2rgltSWJOP7BX9r1BIERVE+fqNm3xPd3JS7Zp5uW
	R5rmRP3oX6/WiijaxQ6xJNpyh9oEmeYBNGIbsoYzBV6zwGoNigtHNePmSKQZO3Lhl59P83Z700W
	lOfIyuYUpIeHJ0za7qTv3m9M4uVBr9CJZf0u/A9+kdQ/tmIlxmY3
X-Received: by 2002:a17:902:ce01:b0:2f0:3c38:914f with SMTP id d9443c01a7336-2f772149c2dmr243768015ad.45.1798805879399;
        Fri, 01 Jan 2027 04:17:59 -0800 (PST)
Received: from [172.25.0.2] ([112.10.199.210])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm265953755ad.30.2027.01.01.04.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:17:58 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] exfat: show zero allow_utime when the default is nonzero
Date: Fri, 01 Jan 2027 12:17:57 +0000
Message-ID: <179880587770.954940.5345083149451052095@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Mounting with dmask=0000,allow_utime=0000 leaves allow_utime out of
/proc/mounts.  Reusing the reported options for a fresh mount then
sets allow_utime to 0022, since exfat_fill_super() derives the default
from the inverse of dmask.

Show allow_utime even when it is zero if omitting it would select a
nonzero default.  Keep the existing output for nonzero values and for
mounts where both the value and its default are zero.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with 512-byte and 4096-byte sectors. For
each dmask in {0000, 0002, 0020, 0022}, the test used the same four
values of allow_utime and the case where it was omitted. It compared
the exFAT options in /proc/mounts and /proc/self/mountinfo, unmounted
the volume and mounted it again with the reported options. Three of the
20 cases changed allow_utime before the patch and none did afterwards.
The test also checked the effective value before and after each round
trip: exfat_reconfigure() accepts only the current allow_utime value.

 fs/exfat/super.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index b6e826e4a..da76ea07e 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -142,7 +142,7 @@ static int exfat_show_options(struct seq_file *m, struct dentry *root)
 		seq_printf(m, ",gid=%u",
 				from_kgid_munged(&init_user_ns, opts->fs_gid));
 	seq_printf(m, ",fmask=%04o,dmask=%04o", opts->fs_fmask, opts->fs_dmask);
-	if (opts->allow_utime)
+	if (opts->allow_utime || (~opts->fs_dmask & 0022))
 		seq_printf(m, ",allow_utime=%04o", opts->allow_utime);
 	if (opts->utf8)
 		seq_puts(m, ",iocharset=utf8");
