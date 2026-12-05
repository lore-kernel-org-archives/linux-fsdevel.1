Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464269;
	b=EMp98Z6itCyP+FqWYALE88llyzrVo36Vhv0S2clEuYIeXjh5QdluFDdWUw9q0lu66xfl
	 U0cldZAw47kL4dwKB3Smv4d3yQQBdRGJ05xrs+WDjqMqqvOh/cJ1xKQOt2jIF+2XP4xBy
	 Q447g6vuurbM9jRp7ecsX2GGY3GIX9A8u5kbCmn6JkyObUynvCoARJwOwMb2uyjjHcVW3
	 bh8x+IOp5I6BWFZRhUiCRg7TghMUGRg2oGR1SWfjo7Llr5Oh54dKiXbISijOcFfnydMad
	 WDoJHlI7YwUrqCXSlBLBBvqrF0/H/JABjAgbRyT2S0jEdaGcL8UvbIX/rndWQctw/bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464269;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Us+SYsDZ1vWom+9VOkR+d4oFsNOM6Mqsc8NjiCBz1Lo=;
	b=HwoMbPW4ZkSmpKnbgkunbgiuPigWdAg3Gn6i4w48GEKwKuIlBoMXVertRBIz77VA9r/Z
	 wksDUAR3z4hT8IPY+cYXdbrgZVdozEbQQyPB2YXuA7K9KQyx64oJqapnzWmZf7F6SsJKV
	 Q9plM5WWljzeqJ/9RcFiSo0ykP9NutiadtXrm2C5g5t52sciCfw0cBsuMURirgwTwc+sc
	 iQ7MrnPfqZo4ygTMOWwencapZMpkoszizf+pSI9OU3aCykT0R8toQokwCwVRJGP2oQPQz
	 BorapVB5sxaQfF+WHvWsWyh4q6ynx88tC41CL24wlrklAQDNb8j+zqyFZ8iLyow/CVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8C8606A322;
	Sat,  5 Dec 2026 09:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 59728b92f09111f19a56ed5b684f684d-20261205
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN
	HR_FROM_NAME, HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER
	HR_SJ_NOR_SYM, HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:16060014-1f05-42d3-aa6f-1e1a0e714904,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:16060014-1f05-42d3-aa6f-1e1a0e714904,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:48bc1ac94e602fbc7b0c9f1274361110,BulkI
	D:261205175052VO5E4CU7,BulkQuantity:0,SF:10|38|66|78|102|127|153|865|898,T
	C:nil,Content:0|15|50|99,EDM:5,IP:-2|1,URL:99|1,File:nil,RT:nil,Bulk:nil,Q
	S:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,
	ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_IBB,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 59728b92f09111f19a56ed5b684f684d-20261205
X-User: liqiang01@kylinos.cn
Received: from cvdaxia.localdomain [(116.128.244.169)] by mailgw.kylinos.cn
	(envelope-from <liqiang01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1367697643; Sat, 05 Dec 2026 17:50:48 +0800
From: Li Qiang <liqiang01@kylinos.cn>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Mikhalitsyn <alex@amutable.com>
Cc: Li Qiang <liqiang01@kylinos.cn>,
	Jan Kara <jack@suse.cz>,
	Seth Forshee <sforshee@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	containers@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] userns: skip id map lookup for init_user_ns
Date: Sat,  5 Dec 2026 17:49:48 +0800
Message-ID: <20261205095025.185272-1-liqiang01@kylinos.cn>
X-Mailer: git-send-email 2.43.0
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

Converting a UID, GID or project ID in init_user_ns calls
map_id_down()/map_id_up(), executes smp_rmb(), and walks a single
immutable identity extent. Return the input directly in the six
make_k*() and from_k*() helpers when the namespace is init_user_ns,
avoiding the call overhead and barrier. For (u32)-1, this returns the
same value as a failed lookup.

An earlier equivalent version measured on a 256-CPU Hygon C86-4G
running a 6.6 kernel with user namespaces and return thunks enabled
gave:

  Workload                     Baseline      Patched     Delta
  getuid()                     141.8 ns     128.5 ns     -9.4%
  getresuid()                  366.1 ns     326.6 ns    -10.8%
  setfsuid(-1)                 167.1 ns     141.6 ns    -15.2%
  fstat() on tmpfs             437.4 ns     413.0 ns     -5.6%
  fstat(), 256 threads       447.3 Mop/s  485.3 Mop/s    +8.5%
  fstat() in a child userns    437.6 ns     437.6 ns      0.0%

Signed-off-by: Li Qiang <liqiang01@kylinos.cn>
---
Changes in v2:
- Drop the two three-argument wrappers. Check for init_user_ns in each
  conversion function so the fallback uses that ID type's map (Alex).
- Drop the long comment (Alex, Bradley) and clarify the (u32)-1 case
  in the commit message.
- Identify the 6.6 kernel used for the v1 measurements.

v1: https://lore.kernel.org/r/20261204064759.49001-1-liqiang01@kylinos.cn

 kernel/user_namespace.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index cd748e1cbace..6bfd7a0d1ad2 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -422,7 +422,9 @@ u32 map_id_up(const struct uid_gid_map *map, u32 id)
  */
 kuid_t make_kuid(struct user_namespace *ns, uid_t uid)
 {
-	/* Map the uid to a global kernel uid */
+	if (ns == &init_user_ns)
+		return KUIDT_INIT(uid);
+
 	return KUIDT_INIT(map_id_down(&ns->uid_map, uid));
 }
 EXPORT_SYMBOL(make_kuid);
@@ -441,7 +443,9 @@ EXPORT_SYMBOL(make_kuid);
  */
 uid_t from_kuid(struct user_namespace *targ, kuid_t kuid)
 {
-	/* Map the uid from a global kernel uid */
+	if (targ == &init_user_ns)
+		return __kuid_val(kuid);
+
 	return map_id_up(&targ->uid_map, __kuid_val(kuid));
 }
 EXPORT_SYMBOL(from_kuid);
@@ -490,7 +494,9 @@ EXPORT_SYMBOL(from_kuid_munged);
  */
 kgid_t make_kgid(struct user_namespace *ns, gid_t gid)
 {
-	/* Map the gid to a global kernel gid */
+	if (ns == &init_user_ns)
+		return KGIDT_INIT(gid);
+
 	return KGIDT_INIT(map_id_down(&ns->gid_map, gid));
 }
 EXPORT_SYMBOL(make_kgid);
@@ -509,7 +515,9 @@ EXPORT_SYMBOL(make_kgid);
  */
 gid_t from_kgid(struct user_namespace *targ, kgid_t kgid)
 {
-	/* Map the gid from a global kernel gid */
+	if (targ == &init_user_ns)
+		return __kgid_val(kgid);
+
 	return map_id_up(&targ->gid_map, __kgid_val(kgid));
 }
 EXPORT_SYMBOL(from_kgid);
@@ -557,7 +565,9 @@ EXPORT_SYMBOL(from_kgid_munged);
  */
 kprojid_t make_kprojid(struct user_namespace *ns, projid_t projid)
 {
-	/* Map the uid to a global kernel uid */
+	if (ns == &init_user_ns)
+		return KPROJIDT_INIT(projid);
+
 	return KPROJIDT_INIT(map_id_down(&ns->projid_map, projid));
 }
 EXPORT_SYMBOL(make_kprojid);
@@ -576,7 +586,9 @@ EXPORT_SYMBOL(make_kprojid);
  */
 projid_t from_kprojid(struct user_namespace *targ, kprojid_t kprojid)
 {
-	/* Map the uid from a global kernel uid */
+	if (targ == &init_user_ns)
+		return __kprojid_val(kprojid);
+
 	return map_id_up(&targ->projid_map, __kprojid_val(kprojid));
 }
 EXPORT_SYMBOL(from_kprojid);

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.43.0

