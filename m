Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258956;
	b=Sp9F9Ui7QnEhJNDlpHaoRTJ4Tfgx25zJd/1Q+amjvJEqbfVUtI8ao6iugnexC62PcYdi
	 C0FycpEkO6hJoPxtdDTqZ+r3riMn+Y7ibxEK6ZpZ2rnF1uvNzSt42I91C/PfchdPXWYBD
	 Lfbml7djY/YZxNW2/9lfUFYY8RaJQIsCRdhmD0mVW5aojYP5w1+y1RNCOh3DjjEvwVrTC
	 IjFmTHQwwHDplVzGIfT8dGMhyINVE7nL4PI1/nD0qQaPxlCDxv7jzC+rNaD84EuHZ63V0
	 NWSU/uChueAPX22fs5zyC3yazkjP1B1BVEpirVGDTIlkL+TeEzkbLdtDiu3LGSk3hgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258956;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Date;
	bh=wmf8qjFtiljVUWLG9A8IxGA29QH1J3ybv51l+X0kTJQ=;
	b=aL2qo3rJIFxpD0b3cI1zqCjRmdS3Q+qLhs+wz/4KhxsfeH/LBi9QFAjvJ7tyKE/NJRGJ
	 eEsIahpPhhb+z8LrGXkIc2wMHP2KhsEF3zR+l4KYyTnVZS0M5+MaNcCvZ4/Npb1pLc0QU
	 jMzSvq6h3bZ29GKs85bpOZk1CBHCeDG+sX11K8TirhX8fF+yZgNZYEmFbuZbEyyB9mOOu
	 fkQfaOFy6cLlE/z2oGTN1i8zctSfSc2kt/QPO37UBaT4OHZkIeH80wiqJ9mAicgE+3i0/
	 5l6AHT4F4ObYyPa60gxtrdiDjtH0tU5/UmmMBj66BhbvOG0dGA8baVTsgxBTMJMEyZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D536606A32F;
	Mon, 14 Dec 2026 14:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D536606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A340EC92FE; Mon, 14 Dec 2026 23:35:49 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    stable@vger.kernel.org,
    xfcyhuang@gmail.com,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] fs/ntfs3: preserve colons in volume labels
Message-ID: <20261214-ntfs3-colon-tested-2@snowrabbit.org>
In-Reply-To: <20261029225856.1173-1-dennylin0707@gmail.com>
References: <20261029225856.1173-1-dennylin0707@gmail.com>
Date: Mon, 14 Dec 2026 23:35:49 +0900 (JST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

I tried this on top of the symlink target fix, on 7.4-rc4 and
7.4-rc7 and on the ntfs3 master.  A label "a:b" written to
/proc/fs/ntfs3/<dev>/label read back as "a" after a remount without
the patch, and stays "a:b" with it; ntfslabel shows the same.  So do
"a:b:c", a label of 28 characters ending in ":Z", and "x:y" set with
FS_IOC_SETFSLABEL.  KASAN was on and quiet.

Tested-by: Showta Ishizaki <zakinko@snowrabbit.org>
