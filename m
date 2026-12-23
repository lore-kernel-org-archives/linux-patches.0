Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029555;
	b=d4i3+Kkk0IxvioHLw4PfEKwFiptdrZzD3TgHbEsgzfhGwxjZv2gy6aqrWXFY/2qw5jL8
	 1Z5LKVLJNAjrmoYvg5HMgkCZfQgKbMWXkTzQ20ryClhAI965p5s0mH0JRFQ3WpdyCElCM
	 r6krroh2xPkOjQAkcv5U4DhrqVL7Fy30mLJ9LQaHl5hT5GVO9e8k0518BP9eeBbb4kKJF
	 4NIZ45n9wT/jVWeMhYyD8CD0mXhWnC2MBtFNprE8PnBH/98YA23OvjrF9tCFcTyapwY9t
	 sgFXrFT6s11RjHC9eR3a0ia5P186qjplKG3coUdIz+srJkfehPe2TSKhWUMCt2xhWjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kLRK7SlX/+9+j6w05UBV3GaD22VXUnkjTqzEbqah1FM=;
	b=WlNl5MMrIJe+Q3zNuI1WErc8TxSaswdyA4t4x2Cx+fBZMohUAF8uuXDMc9Y0jZDsoagA
	 SdR4gGfjl/6wTN0b+VrNr47eJWtZEdM3L9zIK9AtR50+W6xlzbVoOZpdi/+tKXckMvUpo
	 KNI3hNFF25oWHi8dKxYB5ge/HAf7UrZ5C5KKV7p1NSYFgdDEkxKWicwAWSaEokLSB5CaV
	 i1+B8NdZZV9YGZpA/EfmXduKwNJp0XmqV3Cu/Mare8oB82UwsMUW6lmHvXjIWXL81sEim
	 wOnJBtJ3Wvw6c+Ds8ujcsZWQVintwY13U2eC4Zs77dCIlexsCMZTLJvUgPlb1XJscyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIv2gHNs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1736C60A260D;
	Wed, 23 Dec 2026 12:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIv2gHNs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4871F000DD;
	Wed, 23 Dec 2026 12:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029554;
	bh=kLRK7SlX/+9+j6w05UBV3GaD22VXUnkjTqzEbqah1FM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KIv2gHNsjXhzkicF7O8UwqiWIYr5WAuytPHxIDQwSoXx4k2lNOnki0R3jF6a5CuJO
	 sC0MngUMxlRdCIr71avPlT1/PPlruN4RJXD9H+wGS0QlIgK4425azAAIKXwigmv2Hy
	 FEWjkn+odCpZQdRT4Cp/h5bpn4NzxZQhxx+VB/yqONxVGiqn5EV5LvLKDrq8KJa+ku
	 epR02DcfVd2Uy54FHgnA2v59XzMtppcF7UCorDYA7tn4aape3phR+lMOLNjB6s5inw
	 jaWjgUU6sAQuer0jnBHgDlCha0yLz+4jwvmaSwJXWwca5YiVad61oavLBImPe17MQ7
	 e60qAnHyf0hbg==
From: Sasha Levin <sashal@kernel.org>
To: Andreas Dilger <adilger@dilger.ca>
Cc: patches@lists.linux.dev,
	stable@vger.kernel.org,
	Manuel Ebner <manuelebnerli@mailbox.org>,
	Jan Kara <jack@suse.cz>,
	Randy Dunlap <rdunlap@infradead.org>,
	Theodore Ts'o <tytso@mit.edu>,
	corbet@lwn.net,
	linux-ext4@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ext4, doc: remove unnecessary bracket
Date: Wed, 23 Dec 2026 07:39:12 -0500
Message-ID: <20261223123912.1591594-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <086B4B51-C3E8-4964-9F30-D358DB6A7A16@dilger.ca>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-1040-sashal@kernel.org> <086B4B51-C3E8-4964-9F30-D358DB6A7A16@dilger.ca>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 02:44:00PM -0600, Andreas Dilger wrote:
>Backporting a one-character typo fix in a documentation file seems like
>a waste of time and effort?

Fair enough, dropped.

-- 
Thanks,
Sasha
