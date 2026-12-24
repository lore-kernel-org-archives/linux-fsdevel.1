Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114823;
	b=jmJyNgiK6rpPW6y04TQsMbHDNVlLVmkzvxsASATOYhexU7Aj48REnRPFU9+YRFO6ZeI3
	 VxvsZJcs9owa2ypmdgOtISfp2pSL29rF0qJLgl+jUSEw0n6g+lwDeYtrqqlaajHl4kHWQ
	 ocakryrnh82F8bHuqc3nKAX1BVt0yXCBM9rfoaoM/eq4GgFPrStvvH4RfLFJF3PXfp34h
	 0GN5BQln/fg7TgQXlBeAn11HuhN24N+Z8+WtXgtS5P0JBdbxKSdC9pzhqdFYWjCkTYqMz
	 NXLdZe8ar9gcggSg4pBc+iOF96qpaegDK64EEPlyJ3Db5g3iyC0sszqyjEOXxWaVyUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jU/74E41MCCEPahs941Yze6iDBWiZMxn5sp9gS+oRFQ=;
	b=JssT9SBEiNT3Ur9p3Iu9yj3qnQ3LkREgbfUFvVS+cYLRq9NdS1l9Blit7vCa2NKPghHn
	 Xtb3y35OEty+XOSxF7LtHLcZmvl9mGN0UisEJqrEv9egcWTlnDnwLzNoFvpfq/rd4DID3
	 h3Xh5yBFMbOJWrTtyWdx47prpR4OaIAsiExLzmifQswooWnOkH2iYXol8hjnTIztY3jai
	 WS8ZdSFkpOmj5O1bSaRy9NDwjPbk/qoqpg1t4690DgA8dSvJeX7h7q1byoLRBJfblIczV
	 xQixpbSeiO1ycVi0wWQfpZ7jWpna1rn1XNXeYqE2FrDa3Iro8do3bUfVpi+Wpu2ExJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcDrKMrN;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E023D606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 12:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E023D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcDrKMrN
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3898298c88.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 04:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798114822; x=1798719622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jU/74E41MCCEPahs941Yze6iDBWiZMxn5sp9gS+oRFQ=;
        b=wcDrKMrNgpy8EqpdNAWML+MEvj4kqGsQnyZfeNW6f6Poz+EDPz7ZtiEmW62HT5lnpe
         +KML0Pp1iu3nn/RGiy1QSMLBrwo3rR0Cw9cYAFQa6rkbzQmTvvoT3d7QMTboXiKSJHgb
         z1DFZpXY0zg9Fex0nku5lifIvVs4tTjwuYGiYRLR/gNm4/U6sw52UWevk8lxxpUKP1Qo
         gbF18ZCEd3jY2Q/7Nb4NQYKLMole8d+O3Ee6ZRMjp/V2s2fdKaIBaEVJ0rBZA49LT45s
         OaYmZwsMQi6BTFLuVVv77eT62yKJdkyl5UrikYmcaHDspPh73JVrLCQd/m0+GsQabMSq
         qCsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798114822; x=1798719622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jU/74E41MCCEPahs941Yze6iDBWiZMxn5sp9gS+oRFQ=;
        b=nRYkdCogNtEY+Kn15+KKET7zuzQfMsXGlTgW8h3AK5WzXLpZ3MedbKO6mgiMinlir7
         Ip/F5hunFMZKAkmW+c6zU97LQ02sNA6ioVI3hNgSFtVtsWkCVH+Dd7IqRZ2Lp7+V5Pr7
         XQxkBZC8GYcD1Gb8JdESXAB5DPP7gFyl4xOwG18xrh0yGXLwt8YtSB+lVaXZFdlhYGrt
         FeP31LSre7gKZtf2lLVq+nhruwXyFDcaGaFcl67yVYyvPg3DDvV9OX7K9Ex6bes75qJB
         r+LeoSYdMNQB1UTEQZw8IG82osjgndgLia0Hz0s3I6PDX7/hOQgV1v/qQa5RNDY/XjQR
         6tRA==
X-Forwarded-Encrypted: i=1; AL+hErFJzYga2Vga1Ei19aZrdL98+QlbWga4OP+hekQeov59F60tgsFHZRs6MXogX6M3q+Q9Ek7USY1wPMuhl2Bw@vger.kernel.org
X-Gm-Message-State: AB4q+uEIqknHBUjO/kP3l6Pb/G2dIFLBPREUq10+Patwhw4m8dGDwMTm
	zdo62Om0d/FhZVGPko4ZuQUvRk7To4Dhq22xIquz8zP/qva4rOh4brwG
X-Gm-Gg: AZFdTZfilF0qXXZsxCejNIncwpsYze8A3/AZ86mjLIEY7L+iy79Hkj9s9elvMmjyxjq
	u7qPt9OyK3DZX6nCuNKh07cVbXSdV5YPI6wLyKHFPk+K7NwdhCfFr4McNoCH6YJjIbs8+p+LEIR
	4PKLbHS7p4AMhmRy9AVHj3BXEKAfYuVhWpF1djzpaV7myaA6ZrtQV+OvHd95LZaetHgacMS/mYi
	V31ZdvshmqjiS7iQzggpKDBBTP+T0+TIY7NrqYt+BIE8zNg2BDsojrW1SZUhNb0CFXnkt6hN7wx
	mkjQhnj7oI8ijLVP2TSLYkwhDqrXqRW6bqojsSttgWm7Eym3Wr808G3+45DtgXedX/0DWfnmZbR
	6wc7SXgQtB63gIPZsXGJc+tDeSynyutKzRmV1zt76nmMVVkJF+F83Hdq4KIcbXpSlk6pS9Y3MDY
	R3zTxLbsCQYIA4UDSOyfOOgSJBy2z0mhmKgTZDRsfLGo1hb8M/a3pSsqgSY9PETPOnxih0ZqWA5
	vNNhuN+UDa0TKnhJhExMrMUuaDg/4KGAKZrpX2aDvNSN0hvBwCu7k3Cd0/vcGP5ZdlvH87FuJE1
	wzwmpJOqbw70z5gk1Fx2Ih/lJVp1/MxADF3qN7+pCPAidYQ/2ZgqBSNFdP66phdfI3r8+F+IvxC
	UeYaM+GP2m+iiXCj2d/F6Rn+dZWAxFxZE
X-Received: by 2002:a05:7300:5403:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38b1fc8a847mr11212048eec.25.1798114821686;
        Thu, 24 Dec 2026 04:20:21 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm49865324eec.21.2026.12.24.04.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:20:21 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] proc: bootconfig: Track the output length without advancing a NULL pointer
Date: Thu, 24 Dec 2026 12:20:17 +0000
Message-ID: <20261224122017.968448-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

proc_boot_config_init() calls copy_xbc_key_value_list(NULL, 0) to
measure the text for /proc/bootconfig. The formatter advances dst by
each snprintf() return value and subtracts pointers to recover the
length, even though the sizing pass has no destination buffer.

Count bytes separately, as xbc_snprint_cmdline_filter() does. Only
form a pointer into the destination while space remains. Otherwise
use snprintf(NULL, 0, ...) to keep counting.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Booted x86-64 QEMU before and after the change with no bootconfig,
mixed values, a large subtree and an init argument. /proc/bootconfig
matched the expected output byte for byte in each case. A host harness
also checked the required length and truncated output for 170 buffer
size and bootloader comment combinations.

 fs/proc/bootconfig.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/fs/proc/bootconfig.c b/fs/proc/bootconfig.c
index 87dcaae32..673eb15c6 100644
--- a/fs/proc/bootconfig.c
+++ b/fs/proc/bootconfig.c
@@ -26,8 +26,9 @@ static int boot_config_proc_show(struct seq_file *m, void *v)
 static int __init copy_xbc_key_value_list(char *dst, size_t size)
 {
 	struct xbc_node *leaf, *vnode;
-	char *key, *end = dst + size;
+	char *key;
 	const char *val;
+	size_t len = 0;
 	char q;
 	int ret = 0;
 
@@ -39,10 +40,11 @@ static int __init copy_xbc_key_value_list(char *dst, size_t size)
 		ret = xbc_node_compose_key(leaf, key, XBC_KEYLEN_MAX);
 		if (ret < 0)
 			break;
-		ret = snprintf(dst, rest(dst, end), "%s = ", key);
+		ret = snprintf(dst && len < size ? dst + len : NULL,
+			       rest(len, size), "%s = ", key);
 		if (ret < 0)
 			break;
-		dst += ret;
+		len += ret;
 		vnode = xbc_node_get_child(leaf);
 		if (vnode) {
 			xbc_array_for_each_value(vnode, val) {
@@ -50,29 +52,32 @@ static int __init copy_xbc_key_value_list(char *dst, size_t size)
 					q = '\'';
 				else
 					q = '"';
-				ret = snprintf(dst, rest(dst, end), "%c%s%c%s",
-					q, val, q, xbc_node_is_array(vnode) ? ", " : "\n");
+				ret = snprintf(dst && len < size ? dst + len : NULL,
+					       rest(len, size), "%c%s%c%s", q, val, q,
+					       xbc_node_is_array(vnode) ? ", " : "\n");
 				if (ret < 0)
 					goto out;
-				dst += ret;
+				len += ret;
 			}
 		} else {
-			ret = snprintf(dst, rest(dst, end), "\"\"\n");
+			ret = snprintf(dst && len < size ? dst + len : NULL,
+				       rest(len, size), "\"\"\n");
 			if (ret < 0)
 				break;
-			dst += ret;
+			len += ret;
 		}
 	}
 	if (cmdline_has_extra_options() && ret >= 0 && boot_command_line[0]) {
-		ret = snprintf(dst, rest(dst, end), "# Parameters from bootloader:\n# %s\n",
+		ret = snprintf(dst && len < size ? dst + len : NULL,
+			       rest(len, size), "# Parameters from bootloader:\n# %s\n",
 			       boot_command_line);
 		if (ret > 0)
-			dst += ret;
+			len += ret;
 	}
 out:
 	kfree(key);
 
-	return ret < 0 ? ret : dst - (end - size);
+	return ret < 0 ? ret : (int)len;
 }
 
 static int __init proc_boot_config_init(void)
-- 
2.47.3

