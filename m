Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186636;
	b=NikUjhkeG1Lc6IdHV7ltSTFC9mNHq0to+Yi60TjK64sPLKVbhTmLhd27D+uVJoqz4VWP
	 7H+bQqHGukz5K7QTg0PmfQgXAB1ai1E7VUFcVWhsUuCIUbNVz2Kj8U+C9TTDmgEnXvBLZ
	 vKyBBLRU2RFNw80qPBUzJr5OotEPBpxuAAAIJlwL2X0wSVNJ/+idiOC/ZsfTkun0yP5Sb
	 yLueFSE91FPVIKDIWG5lZw0s4wXp9dvCEPvt0MpEA0EciESrdcPpxvLQbrWtQ6QFzCoTN
	 6s8Bf41dEXrM5TKVO+z33fPPUsPTdnkNm9xjJNb/q4Qv0Lwx+xcyEvR6E7ajdd15Z9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GVT/qgYWvP/l+1mGhPhq0+R6lbc2DNpnliJm3SbQ1DQ=;
	b=YoIYP9GX4LWXPQVVVuldP1h0O0mlxuEkClea0C1CJOeHH1a2mMtVXvkQBjxnZmvucQCM
	 1w8liSSkGS7BZAkDn3nosyCquC9SmfHfgLoMY5lgxNC9pADi5Xg7UN7v3+Dpl8XvIZl6U
	 LpHCMmXKEgPY+bN+camkzslb3AbRHmdyRUnXLgHrqttVX7ZIy4JSxs1rwTcWb8G4/wasl
	 B6u1RXRydSJl5F2ZFbK8MlDeg5sLh3IvEPlnU3yZB3hXW6wfmBGbI4bDizbcFNQdSaGxI
	 cJWIBskcpN5bGZ3waCVzcdimNm8b3Zxg2NbdZiexcKijYvKBE4xPa34ZjW8PQvblSZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jb+z71G+;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315F6606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 08:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jb+z71G+
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d46385cc95so9106c88.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 00:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186635; x=1798791435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GVT/qgYWvP/l+1mGhPhq0+R6lbc2DNpnliJm3SbQ1DQ=;
        b=jb+z71G+IzYTIpTS3LTsCg70xzxKS2Js0VWth82rY4HZP4BidqSMyZqBHvEwrRP9m6
         zqnQkMAxNikYYzgLmeNoBteAv76+ZzFc8i5hC60L3brlzNuzBmWW++aWhA1UczteBYHp
         Fl9n8Mr1BLUUNswNVR0uhQcHZMbUXulv4fwFjD8O0S4Skx7NdwlVvdAgXS/Gn5bcdLTv
         jWwuw275q7q9q88L0mj4Hb7dhOT37NT8Abs5beoUTzByuY5TJmzou9Fu7F5ff0JbHZaZ
         jDJXBuDJA5AaB5W40/65HFbDmzKtTaEtrqTpAKmupI8+axZxegJMLkyZVqW7js2MasrJ
         IRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186635; x=1798791435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GVT/qgYWvP/l+1mGhPhq0+R6lbc2DNpnliJm3SbQ1DQ=;
        b=wAIXvnYddTGlHFXGSelqs9YmExFSpStF11iD7Vqg9dO38i6FMxaUxLyj/UWBpdOp8X
         fQ5DSF1X7YJ5qY9+tEepda3fLgXGxp1pGAIFgFOnoF2zj8jJGGDGF890mQK4bQOrW92U
         hbo7n+cy6t2ovvG7NVaFcbPYHrjgkoizyMaKOELqzH6Kjaa9hUQacWZ2skp5lkugSdDw
         ErCYc10KMPSuSV+Fg/tAy9WbCIUpklGo2m4dW1T/VA/MU+RbRxL/LSpUIv2eAokFkwig
         3C1tDL9f6r6VX0pOMLuoeOKaqFV92ozdtImRzX2laqON4463S/0UG6y9jV1U3q3IThun
         cymA==
X-Forwarded-Encrypted: i=1; AL+hErE/4SHzeW8QcJspiiQZ3CAO/D6KYEmk7UzYUhwiJyN7tap5UktBDqeLLKmDoF03j7zhCCF9dpvppnN2UjbG@vger.kernel.org
X-Gm-Message-State: AB4q+uH2++EdMs392NcT8DS8qyStZKvGJMOemTE14+TiqZpR8iR84ibo
	LSfjoOYZgFIRf9znErkgyLWshYO1/A7ik+QjB26PQAOIDRuUm6ot6164
X-Gm-Gg: AZFdTZeUweOiy8edCj91sF25MGB1DpRtXCCvNwkbtotbKV/Ob377E1CzfcBnvEOrDUc
	39qmrNG4S3qwCt4LAAbHuLcRtxzQ6DJ+35zQifmVKVKX3wo0RR+sHqlACaezSd/oYvwyEwqaolg
	9ESeU4hS2q5ptVo0lGFHLq5LaLDKhdSRwOpN0PgzTYQwKjmnq2MZ8U4rUt9I4/P4pMNQoTaddNr
	MNQpB12EHulcZ2ndieD0A7modlo7J5+VvE3ngpTRA8vvvGDNDCOWMSdy+Mfjo9cKa20xtFFOe7q
	EDfMTkPedXQTCHmgeTjFDEaKG6mX9X2sV47nc23j5/JpDxT2tMHi81R1nx0Npt2rmFhtR8b61t/
	CDSDSOujABN0bxexo2ZKZep9+kYdN99/Pi8YauD4FruBvhfX2VCKvr8qsCjLFMFVlth89R3pdL9
	306DnYRXJ4UJ6uKtXQadwGyW8vAxMRMoFFwhn0bs6xqP2RjPz880dHTXjMGui7ZwVNt32tIIYGo
	HI7ir1H0sRz1vjJZ13DIC/lq1mKFwMSLPmhgCrNp6+51DQlW+itaxnETZdfWDqwKuRODaETlACs
	/HBB1angZ9hgWlRR+XxMaCmykrmuYoBzEjVjhp+cY7jeFXaysuKQ8AuIXYtfJkcWzrSq6N3cxzH
	iPtokY3jBAb8QyDlYpgQ8CGIuDf7QbYpFF1JXtoSdZU7w03FMziSlV+/bB9YlVYiVlE/IaP5hUP
	8y5A==
X-Received: by 2002:a05:701b:4188:20b0:1c6:fb26:83be with SMTP id a92af1059eb24-1c9b8187a7dmr10596176c88.18.1798186635226;
        Fri, 25 Dec 2026 00:17:15 -0800 (PST)
Received: from localhost.members.linode.com ([2400:8905::2000:ecff:fee4:9a8a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm57813744c88.5.2026.12.25.00.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:17:14 -0800 (PST)
From: Rojar Smith <rojarsmith@gmail.com>
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nls: cp950: fix uni2char() for U+0080..U+00FF
Date: Fri, 25 Dec 2026 08:17:07 +0000
Message-ID: <20261225081707.1881-1-rojarsmith@gmail.com>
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

nls_cp950.c has no Unicode to charset page for U+00xx, and uni2char()
emits the low byte as is for the whole range. That is only right for
ASCII. U+00B7, for example, is 0xA1 0x50 in cp950 and char2uni() decodes
it that way, but uni2char() returns the single byte 0xB7, which is a
cp950 lead byte.

As a result, a name on a vfat filesystem mounted with iocharset=cp950
does not read back as it was written:

  created:                33 a1 d1 34 2e 74 78 74   (3, U+00D7, 4.txt)
  listed after a remount: 33 d7 34 2e 74 78 74

The name on disk is correct. If the stray byte and the byte after it
form a valid cp950 code, the listed name decodes to another character.

Seven characters in this range exist in cp950: U+00A7, U+00AF, U+00B0,
U+00B1, U+00B7, U+00D7 and U+00F7. Add a table for them, generated from
the charset to Unicode tables in the same file, and return -EINVAL for
the rest of U+0080..U+00FF, as nls_cp936.c and nls_cp932.c do. Callers
then use their normal fallback for characters that cp950 does not have.

Tested with User Mode Linux on a vfat loop mount: names containing
U+00B7, U+00D7 and U+00B0 change after a remount without this patch and
stay the same with it. The seven characters also survive a round trip
through uni2char() and char2uni().

The problem was found, and the fix, the test and this changelog were
written, with the help of an AI coding assistant, by comparing the
kernel tables with Python's cp950 codec.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Rojar Smith <rojarsmith@gmail.com>
---
 fs/nls/nls_cp950.c | 36 +++++++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/fs/nls/nls_cp950.c b/fs/nls/nls_cp950.c
index e968aa801..2e170d2d1 100644
--- a/fs/nls/nls_cp950.c
+++ b/fs/nls/nls_cp950.c
@@ -9288,6 +9288,34 @@ static const unsigned char u2c_FF[512] = {
 	0x00, 0x00, 0xA2, 0x44, 0x00, 0x00, 0x00, 0x00, /* 0xE4-0xE7 */
 };
 
+/* U+00A0..U+00FF, inverse of the c2u tables */
+static const unsigned char u2c_00hi[256 - 0xA0][2] = {
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xA0-0xA3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0xA1, 0xB1}, /* 0xA4-0xA7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xA8-0xAB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0xA1, 0xC2}, /* 0xAC-0xAF */
+	{0xA2, 0x58}, {0xA1, 0xD3}, {0x00, 0x00}, {0x00, 0x00}, /* 0xB0-0xB3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0xA1, 0x50}, /* 0xB4-0xB7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xB8-0xBB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xBC-0xBF */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xC0-0xC3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xC4-0xC7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xC8-0xCB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xCC-0xCF */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xD0-0xD3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0xA1, 0xD1}, /* 0xD4-0xD7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xD8-0xDB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xDC-0xDF */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xE0-0xE3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xE4-0xE7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xE8-0xEB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xEC-0xEF */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xF0-0xF3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0xA1, 0xD2}, /* 0xF4-0xF7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xF8-0xFB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xFC-0xFF */
+};
+
 static const unsigned char *const page_uni2charset[256] = {
 	NULL,   NULL,   u2c_02, u2c_03, NULL,   NULL,   NULL,   NULL,   
 	NULL,   NULL,   NULL,   NULL,   NULL,   NULL,   NULL,   NULL,   
@@ -9415,9 +9443,15 @@ static int uni2char(const wchar_t uni,
 		if (out[0] == 0x00 && out[1] == 0x00)
 			return -EINVAL;
 		n = 2;
-	} else if (ch==0 && cl) {
+	} else if (ch == 0 && cl && cl < 0x80) {
 		out[0] = cl;
 		n = 1;
+	} else if (ch == 0 && cl >= 0xA0 && u2c_00hi[cl - 0xA0][0]) {
+		if (boundlen <= 1)
+			return -ENAMETOOLONG;
+		out[0] = u2c_00hi[cl - 0xA0][0];
+		out[1] = u2c_00hi[cl - 0xA0][1];
+		n = 2;
 	}
 	else
 		return -EINVAL;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

