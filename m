Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978809;
	b=YFWXXmemiZKfGRkj0MzQDcloRUNdtDLdbjxP3r4XhedW9NRfHLLjKKS41rAnM8ko3sYs
	 xIW6edFslgmB3yP/t7nf0LEZWGJfXZwAqEMcmm5tp3GNGgp0ujy3xYuAOcJXMhTZp8pDS
	 lBLPPHh+fvIRAQR5smH2qh2bKDs3nINZDZrt5MSb4qbN6gA5wxQHglXGiLYu58MlooDRP
	 5LaYxiQLJXfmOKyRgjlNrNQO6v4rjV+6oCCoFFv+0+2QpLhWqzAViNG1C36Il/JbC8g4j
	 BhwK1iNhQaGQ3jrA7nSLsUZlC7iRfmVehhXu7Me7WM7dphI7YPGQE02+v5AMz4F4O9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8DRv228Ruen80QNA/VSHGNEY11rqNK3CPhjLqViWZt8=;
	b=S4M2y4385i71vdpmCZBNq1rUQNXt3bUVRE1uBcSolpEgLjv4n3B4ZjLeBdP7OFjiCzOM
	 fTZSM/Uv6LJgYHtB9ef22SBE0y5A88GPFZiiU3PiDOkBSR30dFqKR3Vmpvw3RgR7kemZb
	 lZUM27cq445R0ke9zcDcrteAMm4kUz7tAcXP9rTDOAC82WAme48kf4GNV+SCRfo8PT5nE
	 6r0IHQ/Cnk9/7KHHf2PiLwB9cESJXtsiygykhiXD8LOpR7VA2245OzOZAj+Ri4aRQtKPC
	 xk/CZvuLHsPbnN+pWM6RuIaB3Leq9GQku8EHuTY/CZ6383H369n3BO1J85kEI+dXvYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+Ua1swz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB05606A323;
	Sun, 29 Nov 2026 19:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+Ua1swz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0659E1F00898;
	Sun, 29 Nov 2026 19:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978809;
	bh=8DRv228Ruen80QNA/VSHGNEY11rqNK3CPhjLqViWZt8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K+Ua1swzl0IclbxACnyt957EFUY+L8D8JpdprmnSO4SVgk/vKQXUHgYnqXEpkn0/X
	 GbOjEyvzORcC8RpkASNa/ZJlH4rceQpPgv8TVEd42YQTEKxRJWPPzrcYOTnOfwz1U3
	 vcLmykqsgNUNpjSsHK4sKLmQr3kqOg6FDEZ2stKjUSsM9gUO1Zvl9lCmGPMOOfbqOz
	 QGBl9iBWl43mlBt/tlDuZtE2jEUkQvD+h91RbO2QVuh486kAfByYnUsQVKrxQBjFBF
	 hLjfl//sgpQ7MqX7a7wqNpCjX5WH2PcGlSk3wyMNwdQiQGtzidxa7vOuZXPqKWtwTZ
	 dmu71fk2YIsIg==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Jason Zhang <jdz@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 205/816] ipv6: Flush exception route while replacing nexthop.
Date: Sun, 29 Nov 2026 13:59:32 -0500
Message-ID: <2026-11-28-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2def57fb-2b81-4208-be31-efafe2e78734@oracle.com>
References: <2def57fb-2b81-4208-be31-efafe2e78734@oracle.com>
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

> I think the needed prerequisites are 0346ec2f080b ("ipv6: Prevent
> rt6_insert_exception() for dying fib6_info.") and then c66d93e68728
> ("ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.") before this change.
>
> Should we drop this for now ?

Yes, I've dropped it from all the stable queues for now (and its 613080506665
("net: ipv6: use the new fib6_nh_release_dsts helper in fib6_nh_release")
dependency from 5.15 and 5.10). It will be requeued together with c66d93e68728
("ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED."), and with 0346ec2f080b ("ipv6:
Prevent rt6_insert_exception() for dying fib6_info.") on 6.12 and older.

-- 
Thanks,
Sasha
