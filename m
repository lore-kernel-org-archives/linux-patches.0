Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733156;
	b=FnZ5E9DJlpwrgDMEW60Sf6TZo3eJxFXS9btMBlHYtiHWV4OscXzeFaAWkYWDaZeOzqHB
	 a79NAuq2XWoPbUVangtGhJT8iPc7j6P9tRqCALJilLYppJqOJSJZhtvgy4/QUJCRNQML0
	 tpzI2YGsvqX0YRkzZuS2kKMBjPwrsMNANzg9gye37abTsUk8iAyDS+1N4DMVALXhaTW4Y
	 IYaFD39egZ/zIo4glSveIBUWuHssXtZ/tVPd/sn+3hrObELINlnZZ7bass0F50/WCU3I8
	 U1uVbFD3i9YpI0PPnsYfaJXdAJuP3jZT4A9qJmy0cHbgBbhY2puQlkEEzE2FUvqKnYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VQ9TrE1eYIl6JIkMEZX6Y/EGTV2QVTCUgUor3qDR4HE=;
	b=pgGgO7NLCIenaC7vpA27f8uQI4ooKfdai7+VFF0puGktNAT4C+ccWgEJDMpcfp/XB/OA
	 oVjrbwfOOBWL3yjAVsz0b6hKwEQIL/h33hLIjDv8g43mGBN9pRBrrQdMrI9tJeVCtoMZU
	 fQpzhNxio+fEiCmC0bdWzTM/7+cuIOGSLDTwl0ZgEtBncLrrfwmAz32tew96rtQBhuDlh
	 qME4GOJccSna4I6+ez6S52cAToFYXUlLoApC/WTVF0gjOgulTGDfSF++pQ5FGLs5kw4XB
	 A1Nb30PcjGlR7GNfnAYq+4bkY+O3s2wQnjEjEJ+zNlwWoMm3lFc24RdD1INq7Miczjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcLZ9uQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EAE606A333;
	Sun, 20 Dec 2026 02:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcLZ9uQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC6ED1F000DC;
	Sun, 20 Dec 2026 02:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733156;
	bh=VQ9TrE1eYIl6JIkMEZX6Y/EGTV2QVTCUgUor3qDR4HE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TcLZ9uQvqLivciok5ZEhf4zEnlMjJjzuluGnFUjRYK64Kiczk6WTz6U5R+9TGWOoo
	 wUAGqR8YNsKQRKvr/zTuJmWcpCAQ6xbo+jW1knFy8YQWYrVZxfM9nToJEZ/TtD7k3W
	 CSu/F6KQfe8UWJY1yPIK/6mJgZWNnmU5isYp17TqNsH9MMOob+TeggOyvPCnN2HzUv
	 1F2RPFCkYcDq5QdLAXr5gvRS4aTXvcdTgNGttAxik4nRbPif76+htiruXR1AtRcJER
	 8crum4O5BdrVYVvSW+kBFmZS5Cb8jg+lyHkYzrj55TnBO+Gq+YZdhGuTObHpJOdgSe
	 b0cfnzm/6L5qA==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 687/747] nvmem: core: validate DT cell bits before allocating the name
Date: Sat, 19 Dec 2026 21:18:43 -0500
Message-ID: <2026-12-19-1-daily-reply-0030@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f7b85d8f-ee5c-4cd5-84c2-f0e784a14866@oracle.com>
References: <f7b85d8f-ee5c-4cd5-84c2-f0e784a14866@oracle.com>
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

On 12/17/26 20:01, Harshit Mogalapalli wrote:
> The new return skips both loop advancement and an explicit
> of_node_put(child), losing the iterator reference with CONFIG_OF_DYNAMIC
> enabled. Upstream's scoped iterator releases it automatically.
>
> Lets skip this ?

Right, and 6.18 has the same leak. Both copies already went out, in
6.12.123 and 6.18.69, so I queued a stable-only follow-up for 6.18 and
6.12 that calls of_node_put(child) before that -ENOMEM return. 7.3 uses
the scoped iterator and is fine.

-- 
Thanks,
Sasha
