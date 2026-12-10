Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836778;
	b=nl9NqPxz3KlYfOKGp19Z9TTeDCiq8SAK7mtzGpZWO/8pYqIBn5QLJDIuhTAbHkQChEn0
	 7Q9z/ov4go4kiCSWcqWTZ8TKUI9IWWboWQs7JuGP1KmUr+NyXkBvfpCv3h/umkHWM0c5g
	 Wmd2nyvGLi4o7RmAYODS1K/7ljB0z4DBZ4Tx1y6bk0p/wx/1DyseIfrVIpg+fFEdFYq1x
	 9XM0gPyHbK4fiB2UMG3dVneU9W1Mg3i9zqq/Nx2r0qW5jZAbKvdn6KAUVF/fRiYNQqyPA
	 Lr2UymvIaknphCxUeQRrjtuhk4eybwVPqHw6V1uMkoH2LP5GSAC6JFUZxCwwRzfEO2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836778;
	h=DMARC-Filter:Received:From:Date:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=elntA9HqInMgfGBGLfIcjWAzGLiTB8hi8YB/yRIBMV4=;
	b=cEo9I7epKffmXlqRFjxAkIJkjoE7G6tmFQfXCvzruJXFLtwOPtlqnjGqMc/4x8/Uui9e
	 WT++75F1Wozyi4I/QYznEYClkKKpDpRc8N4L6TCJeiIpzq1Q9xLhF6GeEQkgI1rEloNVs
	 ILhdNfCst0AsdXvJ91HQmsheHnLtvIW20Ph5vLRn67OmRw2XC0XCMV5TeRVEK94NEt9Jb
	 2LmRs8a0biE5dlbUqq5uodyjhyUfy3xlZz+QUWKXg+zcD2Fvwt6LLeOqVE5dO+DcnCEj4
	 nfpe/PRECF7NV1KWIAe6yjWxYL2jSn+srSf94LzSXaxVsDfqI/ypv6ruqC7LABeVUMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE755606A31D;
	Wed,  9 Dec 2026 17:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE755606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 14324C92FC; Thu, 10 Dec 2026 02:19:36 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Thu, 10 Dec 2026 12:00:00 +0900
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 0/3] fs/ntfs3: volume label fixes and nocase stream names
Message-ID: <20261210-ntfs3-label-0@snowrabbit.org>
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
Content-Transfer-Encoding: 8bit

Three small fixes found while testing the label and stream code.

1/3 stops a label of 256 characters or more from wrapping its u8
length; 300 characters used to be stored as a label of 44.  2/3 makes
"nocase" tell f:é and f:è apart; they used to share one dentry.  3/3
zeroes the tail of the cached label that FS_IOC_GETFSLABEL returns.

I tested them on mainline (b83b037f934e) and on the ntfs3 master
(6ad211033e3e), with KASAN, and both gave the same results.  With the
patches, writing 129 or more characters fails and the old label stays;
é and è hold their own data, and É opens é; after "ab" is written over
a long label, GETFSLABEL returns nothing after the NUL instead of 251
bytes of the old one.  dmesg stayed clean.
