Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849421;
	b=gRUQESPe1FH8cMhuOkySRN4bItAeFaUfkklcpJ+i2yLMgJhNzUA5CS+wX98S76S/ot7q
	 1d7hmg95ly0y3D6Hz42p5fzOuWPYLUFVHMorbB3P0oL2lYwD2SulISeIZpzFPca5o+NrV
	 Pd25PQZLKxnuFwTPYc31K3UPGKB+EeVMM6m00xtLFLp/K5UIXhCDsBSIS5FKK07WqB//t
	 f7nMy3hV2p5go6M4s+AKXb3w+dZ/qGRHjTmLZEpnt+TaBInCj8RIEowNPCLpXg2LRvOAa
	 JjUjpSWmk0lBPfiHHCcoq/mZhFd21EGKEtljp+DwTagtxkJVgv3kXhDzE6XvCEkC6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849421;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f5vBMcpFb9XU7ulsRtvzL0VrNFeHXV1Gwj9W0hCxmxA=;
	b=s9oQYu2pyfX59V0O8o7TQhWKFJmu/mwPV1VtgfvXPNL4HQObJHo9cnui88c/tIlnG+8q
	 zI6BqelQ8GynE3d34RDa6qs2oj0v8k96NF+gAPdAxVzNPVHpUXa/09lx322vCAxYzAijG
	 S9kxQaXGovrOp1gqBh8kBrj/zt5UIOrT2AiAjnHvNgU3/90rGRGrIW0DaQQHrQRaysRPD
	 wahzl8lej74ShK7yEzSA2Gg339EkjaLVhF9sFkoMUdcyeafyLTzYBU4VpEoQ1sw7LhNga
	 Xtz2hlLPxc1L2bZL6rsHhle3IZ3GShsyw5xbMB452a3G8J6c6NwVnXHTWQpSXCzzK+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLiJT+Kn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4A375606A338;
	Wed,  9 Dec 2026 20:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLiJT+Kn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6114E1F00A06;
	Wed,  9 Dec 2026 20:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849420;
	bh=f5vBMcpFb9XU7ulsRtvzL0VrNFeHXV1Gwj9W0hCxmxA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bLiJT+KnBfoJkONetLw5Cobpc9T8CVM/ZoWFTE0RCcIt/T5ZmRdQqjIccXdWrKOIg
	 YUtY3i9sccTG6VK5tkBKvSLFUVwXfh3Gbj32kdFNfnzhMF4CKlAZSZQNEuLxEOdsvC
	 yDB0akOCTtEojFoXoA1upei6lqFmra84Up2ycvUKMZut34T3tLklAfeCozdywBH7bF
	 sr2k96f8sSp8zmijf8r6KyiRXFxoW93mG2smjSd3MPs91OYZd4hfG4QnpVyQQs8ryJ
	 IVwNzlsD5yFGEj+rmV3v9yvPsH5lvCtqyT6u8LGnkSYyUIrCHrmrsEnz55bwvqPkx1
	 7LquOfEr/vXuw==
Date: Wed, 9 Dec 2026 22:50:17 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Christian Brauner <brauner@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Andrew Halaney <andrew@amutable.com>,
	Jeremy Bingham <jbingham@gmail.com>,
	Tahera Fahimi <taherafahimi@linux.microsoft.com>,
	Serge Hallyn <sergeh@kernel.org>, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v3 00/90] cells: a container as one kernel object
Message-ID: <axm_CYprR_TQTAoC@kernel.org>
References: <20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com>
 <axmlaLoAthLdmoP9@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <axmlaLoAthLdmoP9@kernel.org>

On Wed, Dec 09, 2026 at 09:01:00PM +0200, Jarkko Sakkinen wrote:
> PIDFD_EMPTY is a force majeure choice over clone3() as Cells is a
> namespace group with parametrized constraints. For runfd() using
> clone3() is the only possible given that it is a launchpad for
> task_struct. Just addressing this on surface disperancy. Both are right
> on what they do.

I think I should have emphasized this. I think that orthogonality is
useful architectural property to maintain, if possible, because it
lets to scissor from two orthogonal directions. I.e., I think it is
better to improve and streamline the current PIDFD_EMPTY path by
its own means. I've studied the implementation and this my neutral
opinion on topic, or best understanding ATM.

Br, Jarkko
