Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048746;
	b=bpgmFFNmYgVr+6LHE3Vgq0w2wqXC+0EtmL8VshmjutkPPR95A+o1v4aOnaKc+OLd/Sno
	 6JyA1gYPTa2+rv8C1V307Ui74lrUgZZKjz9xHSfG8ktdtTCLuHCkMrp939AhzYCQe4qzw
	 c09FjmUEeMhdRKP9JTwDSJiYm1sojGzDaRwbXY+mtLnZgHaCgUOjR1hvQMtnHBBnchKFH
	 xoRr6tx6MOR7y3uU2HC19RpZzs6JYe08crWmCiNQ6x6HAhQ95nAOlL8Pm2KqsdCtMjMNE
	 eqvBpVJZYzQK6FKeTEFta/jFJcPef3wEDLD2vsk8rcrJnlVGoEPeoDVs8aHKrUi15Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e4hDPR2dllZa9Z+S/4ZgPc6QCV81Q9Tee5iF0wpBITg=;
	b=rop0UwSi+rNDfHF95f7OkSKKJU83/f492vXS2pRWQOwsNt4k9qyQDmbCaK3RTzyY1iYZ
	 8SrrlbjqntA8xLysrVaKw1maVUr5sa9mxvDcGqE53jwcRzAWm6z6ePzrVaMnPJm4Cq6KB
	 FdsT2sX/3Ocf92FOGFr74z1itOKfx/nJYxevne/wvWwqQp35unrD870ZZ6/AjHy7IPtnv
	 fgJC9ZJXcT/v6m3+z+4MLOX5jvRqOjCgHbVJq+tKWSXP8S+zEyWsuPhVyfXBNUeEWMiGA
	 N2lRYV2AF69eLsJtpNrXBGVgrTyBPj2T0oPvhjMYUljdFYXYqv7evlY7FqGFzOpn+ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azCvQw81;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BDC606A338
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BDC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azCvQw81
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso3753846eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048745; x=1798653545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4hDPR2dllZa9Z+S/4ZgPc6QCV81Q9Tee5iF0wpBITg=;
        b=azCvQw81QlCU0hXw9Bys3GvBDTw9JZ/qjpgiAAON/uWYUpu/wEFRFAaagV+RXzww4V
         7jCC1sgJ3H+lXLHrELRuP5anbnY9EwysArZkJt6lOP/S+vnyi2iZPBUUMA7pz9tJhAw7
         MAiN+N3pgBaRQT3vNAnRCunFaW+wqxNXTg7qm5wpclpE/YL+rfd6bd1Z5m0X4OZMyKYp
         XLc3IEc7dS/4GY7+TdDt1FHJDUuCVPZCPnzTe+wUaaQPrKTXksHMwK1wcdM4xpjNT71b
         CC8dXRl/l+a2owuecTjcvLvE46LgdA6riXcvbkzarL6ckOOg0U117BHKLtgKE7QzyF2N
         2JkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048745; x=1798653545;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4hDPR2dllZa9Z+S/4ZgPc6QCV81Q9Tee5iF0wpBITg=;
        b=ZMWIUPtbaARj7f3hu3CxDdu6Q9YctU5Vg2f/9iLkkv2o5qcyxOkiY03NTi7dCh48iO
         laQwJZSGjOKQL8dBWh0qWHfwHNbm0reVjU+NkN1r71G+T1SIoBePpmDyx8so3WUO/SkR
         xzfzOYk4LEEnpkqLEERR4aMU9FJjBY38ortGjoHVya5O7qUePsYXqQi12hSq0aB2gwh4
         tIAbtjMlpW5d0WeCmceYaEG+XPQ8OzhWVN+jxOpJN+aS1k7j7NuwyJmtBEUXS7GF2WCr
         XvFaTa6rUA6HftH1w40lboA4f7ND+9f/QviRbSE4Cfhyrvq6c3zHNBfgYHNWzK+HUP61
         a17A==
X-Gm-Message-State: AB4q+uEAj02mzQCNIAsxdcUtwsSGu685nCrsJWXFNPjB86w2Ri7fudCg
	t0xJWIvqAhRDMGRlnGMpf+zXY3oSWtmb/LwMyWXzksJN3rA2P7wmmYhT
X-Gm-Gg: AZFdTZdS1IvCusi4TIrBN53sTKKy07WpxstPTiPXHIJrmQ65otYMJhkykxHRIs+YbvJ
	SgDvwrnMvDQ5svIMwX0QGy4399Xw6Gd8h8GoNtFKqdLR+aOuBYRkqWYRDH0du8jE61T8/uGFMXw
	ru5R9iD7ITicVTqJRECbo9s+UiNhgFCAATVVYRA3iwZBQF0WYMLAONJEaLl7nhSINTSC00feLgm
	2Nc9i837oFsuuAJ85aTHonrU1DZwwh/yqycXyZPHHCZEcX/0E0BYLfUXDkS5ETMyoNTJx+PadkM
	mcsCxBijJZf9HxQHzevEXwSurdHDLNnMQsWACVXo1DSyN2DCYsxP26MisEhMmInJBD+V5ncPjHV
	sysDRUeJYEqt5QE8tFZe/6qw7EvAtldI/1N4A2Kup2z1P5w77eSKtvshAKj73cF4MC3rARwAb5A
	u5QHRHGrrro6BnPtP/kAvcvB/GW8kTHoa/JQzlZn843rARJCsGV5Vhnme/jPE5myUbE0AkRo8VE
	tkO+hwnpltDs9SuDSvYQzNXy0aZiVrCYNArNBx+JQpoyfmthSc6zHzhhfFd8YZimYHl4Mvnu83P
	uwmMkaQYpNDeOxvrfEJmIOmNiQpthIkEPOWBUvjpITtw465d10c6+WEIfJZPBjsxx8creUrnFpS
	HxU3rLqQzw8ji+1Q=
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr8941987eec.1.1798048745168;
        Wed, 23 Dec 2026 09:59:05 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm43863261eec.20.2026.12.23.09.59.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:04 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ntfs: validate collation rule of view indexes
Date: Thu, 24 Dec 2026 01:59:01 +0800
Message-ID: <20261223175902.94032-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The $Reparse and $ObjId view indexes are expected to use
COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
rule makes the lookup path call the collation function with a key whose
size does not match, leading to a stack-out-of-bounds read in
ntfs_file_compare_values().

Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
loading the inode, require the MFT_RECORD_IS_VIEW_INDEX flag for the
$Reparse and $ObjId system files, and reject keys shorter than a file
name attribute in ntfs_collate_file_name().

Fixes: af0db57d4293 ("ntfs: update inode operations")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/collate.c |  4 ++++
 fs/ntfs/inode.c   | 17 +++++++++++++----
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/collate.c b/fs/ntfs/collate.c
index 5417288..8a7f168 100644
--- a/fs/ntfs/collate.c
+++ b/fs/ntfs/collate.c
@@ -100,6 +100,10 @@ static int ntfs_collate_file_name(struct ntfs_volume *vol,
 {
 	int rc;
 
+	if (data1_len < offsetof(struct file_name_attr, file_name) ||
+	    data2_len < offsetof(struct file_name_attr, file_name))
+		return -EINVAL;
+
 	rc = ntfs_file_compare_values(data1, data2,
 				      true, IGNORE_CASE, vol->upcase, vol->upcase_len);
 	if (!rc)
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index fb84328..1003753 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1097,6 +1097,11 @@ view_index_meta:
 				ntfs_error(vi->i_sb, "Indexed attribute is not zero.");
 				goto unm_err_out;
 			}
+			if (ir->collation_rule != COLLATION_NTOFS_ULONGS) {
+				ntfs_error(vi->i_sb,
+					   "View index has invalid collation rule.");
+				goto unm_err_out;
+			}
 		} else {
 			if (ir->type != AT_FILE_NAME) {
 				ntfs_error(vi->i_sb, "Indexed attribute is not $FILE_NAME.");
@@ -1196,16 +1201,20 @@ view_index_meta:
 			 */
 			extend_sys = ntfs_is_extended_system_file(ctx);
 			if (extend_sys > 0) {
-				if (m->flags & MFT_RECORD_IS_VIEW_INDEX) {
+				if (extend_sys == 2 || extend_sys == 3) {
+					if (!(m->flags & MFT_RECORD_IS_VIEW_INDEX)) {
+						ntfs_error(vi->i_sb,
+							"View index inode is not marked as a view index.");
+						goto unm_err_out;
+					}
 					if (extend_sys == 2) {
 						name = reparse_index_name;
 						name_len = 2;
-						goto view_index_meta;
-					} else if (extend_sys == 3) {
+					} else {
 						name = objid_index_name;
 						name_len = 2;
-						goto view_index_meta;
 					}
+					goto view_index_meta;
 				}
 				goto no_data_attr_special_case;
 			}
-- 
2.50.1 (Apple Git-155)

