Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234333;
	b=Mql3QmcwzfvwiEzZNf0x2NwOtSbMlT7A9/yaT0DtZ0vRb7G+YwsvI1NmDh9T8csYayeF
	 ren5NV0gDs0eXYnc63n30MDCMc4cIc6iY2PtoTLxwyirvVLeA/0w9eftU5LzNiTdleGfK
	 i/ix3hpK4s9RlaMz7kXoXfHKVbHgFIh4GsRh2Lie1GsY92kTHEs5+S1yVPSSlnjWnxp7q
	 v9zNCAFcfR/HSBUdOGLkCFbmMChIsgHay7FTqa+auJ1nOtdo5xPcV2YeAc5BpT3rmiVLR
	 8IyUMPWTCke84lWuX3cdvHvAj0IaJ2SR0XvAKq+2LJyd9HSY5gGv6CezEmfjFr/qK3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234333;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0cqMUokCqM6xTpqf22EdtAr1otFHl+roOgU0pp6+Jrc=;
	b=Xx84N91f/b65yKfRzvkl7rDUUVRi2GdGsE58WLt2Do8kWkej3rXvFJfJktnRpfTgM9bg
	 Oo0cVwDG6uhymv02reH9SNVH50hmUl+CJheMcBVvYrRTJr4nihC/nWDEjpKQxK+Po4PH1
	 srb7HzGa4N5OUCbLH/J0XXCsDMRTyCHmI7zX2G93smwYwyqDHgpqeRL4KdiaeQ1lC3Unl
	 YdpaC8ZGuAFg1yHkLx257NcpylDxDDLtHxj6o43xC/lsQBr7RPToxIXpJNasVi9rSPMIV
	 YjeNM4vzhNq9QCZXeHDkSfha/28aa38FoO6dC8FlCzklL9GSGUO2yj9i3VBrhEpMC1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=navznu5b;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70681606A689;
	Fri, 25 Dec 2026 21:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70681606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=navznu5b
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 8959CC935C; Sat, 26 Dec 2026 06:32:11 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798234331;
	bh=cC9bG/RCTi7/3Z+KfBxUw/boa1Cy9nhn+TO0xYQPVyg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=navznu5bqSSf1BL1Gxs8/9B+/N2uqoMbIBQjTjFj+oasK/lt7pUgUMobhkvbvft9c
	 aXSsFkfuewrNi9fhKBfD+lpBbeXFnJbTf3i1H+x/ffzXsJZy/W4a7l0plSE2TvpgDI
	 VXZ9UcnKNzso/gT8abPIUJhOVRQyWhfY8PcTX4HDZvFZvmNen9UjKBkGsnMxP8gesc
	 BZBkaDe7VRrAqexduBdE8dpgMM/Ec3601erlKTGQdQE8ph6x8oaDKaha/MIFAh1F8a
	 wHqqzgODlT1h1RfPT4Z3IiIBcf2+RsH/89kaGjJuH1aZqtlD9fyKozFdv+wU6CKS0P
	 U0EIQecTVclJw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Ali Ahmet Memis <ali@iusegentoo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v3 4/6] ufs: do not take a filesystem NetBSD has mounted for clean
Message-ID: <20261226-ufs-suj-4-v3@snowrabbit.org>
Date: Sat, 26 Dec 2026 06:21:22 +0900
In-Reply-To: <20261226-ufs-suj-0-v3@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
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
Content-Transfer-Encoding: 7bit

NetBSD has fs_clean at 2, FS_WASCLEAN, while a filesystem that was clean
is mounted read-write, so it is what is left after a crash.  ufs reads
it as Solaris' "stable" and mounts the filesystem read-write.  Mount it
read-only, as one with 0.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v3: unchanged.
v2: unchanged.

 fs/ufs/super.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index 614a1909b..e5a7d6d1f 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -1170,6 +1170,12 @@ magic_found:
 			UFSD("fs is clean\n");
 			break;
 		case UFS_FSSTABLE:
+			/* NetBSD's FS_WASCLEAN: mounted, or not unmounted */
+			if ((flags & UFS_ST_MASK) == UFS_ST_44BSD) {
+				pr_err("%s(): fs is active\n", __func__);
+				sb->s_flags |= SB_RDONLY;
+				break;
+			}
 			UFSD("fs is stable\n");
 			break;
 		case UFS_FSLOG:
-- 
2.54.0 (Apple Git-157)

