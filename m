Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605170;
	b=eosKGYOgULxKicjsn0smE8UGyJ1ZW3dMhNiaBJju1QmINfzS3nsDNhOSh/3hdAqzBhpa
	 5oDh09/elFcs39AcLYs2vDa0rvOsoHcENy4yMaiSIp0o2SHoMbwbq8W12TULnTtjxbv9j
	 RpdesuoYxQOlBZgndrH/83AXt+D42N35HcTk6kYQyjd9n7CYz2wUPV05VF8y2HxhEfFKo
	 eAgj1KUIvE8MIwx15h/q0nBdaTJ2ZiSHC7NYb54i0FLd4cKWd2QO7GjfmYZE+KW6kIbKC
	 pqltonZRf68LD7minTG9Hva7ajKABxTLEMDG7cK/3SG2U2+THU3E/aI5J7bgul7ZJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605170;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rouYofr84AB++RTf5NUWRG8zRJgwJB8zehBESoc4/JM=;
	b=dJUDXXyLLv7HBAe84jpvK56nKnFV5lcqFsvb5D8wf7THcyk1chHmoMUkDWzdX3xMXIKw
	 jm9o//xQf/IDqC+2POLHZ6sZEQE5uXUIBQmjg5xS6JIXnxQgPrtEC657KP57YsuOPwDHE
	 LF8RG0D7jK65fnCCLBWe58JMR4/3ffOUiHEKjWUaf2mPTOM+LI3UKobYtcjp0p4s3n8qJ
	 AaoSWQv8H6uYvP5vfLJzMictQ1mSquLHTLvEt1xiMVZ97pETnrkwGWWbw+c7Ylw+UDskm
	 MVaZ/6wskw0uboqySFIpD8t8B41vtdOdL16jWoJext/QzonkWfp5X4YiOKiMTic/HrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsVoz4tL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2E0A8606A331;
	Fri, 18 Dec 2026 14:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsVoz4tL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 627361F000DB;
	Fri, 18 Dec 2026 14:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605169;
	bh=rouYofr84AB++RTf5NUWRG8zRJgwJB8zehBESoc4/JM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RsVoz4tLAj2W5D51hJOeKj/F7kfVhGZGwVc8gOLluoVF8vrw0lZPGLBLSIC1IdQzg
	 s2swrobTUBstiDhjI6XbB0KSrw+Mto/Y87AveJB0QZQLBzllnPmycRPnfAU5OZ8TxW
	 JMSslz9BONdTFQ8hIMd8jSkSUJ7CYn3UZF8sMHc0RI8V4cHaRUR/L/SpmMe0xdbANW
	 icvsqp9k4o2P393vK6My6dak7T13hJsKv8cnBQ0uYTwRiD7zpL1AbeVwfRvgM4O6OY
	 VDI/Lw3qGHS9U6XMZGyQccvQ43d9i/4EgLrIXTjjz7DgEgVdZzoYjoqfh1zIBt/uXW
	 t3uRLBHmEzFNQ==
From: Nicolas Schier <nsc@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: linux-kbuild@vger.kernel.org, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 patches@lists.linux.dev
In-Reply-To: <20261217223219.51177-1-ojeda@kernel.org>
References: <20261217223219.51177-1-ojeda@kernel.org>
Subject: Re: [PATCH] kbuild: add Bash completion for more Rust targets and
 `CLIPPY`
Message-Id: <179760515714.2554496.17005870167781341860.b4-ty@b4>
Date: Fri, 18 Dec 2026 15:45:57 +0100
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-96b3f
X-Developer-Signature: v=1; a=openpgp-sha256; l=742; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=EKX6OuDs4+yIrgCarqersu6+/oe4BBiOXxgUYIMBVFo=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrJUcmW4YCnLi9yu1yUKXJnxZ6wVhJrj8f15H2A
 YWlEDPsJmqJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCayVHJgAKCRAHUgpwFiYS
 aY3fEADMNpRuJ7pnRF0oeWWfo1EymyNiI69DgS3fOswzh5R1B+H0EUzrOraBv5X8TygxpwnUa8q
 xlnOXRjUsiK9ov1WCc0j4amEawrAW0NZQZvhSW4syI74SxsIa2SxUhfnhALl/QIFbVDVAVGMUvF
 RxslJVyiWl8KqF82oEthWPMoJXk/DOH04k9FPyEzROoop1zu7n3SXkUmffCPLhy58Qqg2Qlpewf
 ur3Gkei2XWvzbkJYb1+nu0ZeV6b2qXm8RPs8hYsigFRMlGQJvm4IJ5nQZlfnjksPzoPwEnl77It
 bTbzNDcgE0/LARM01m4AbAmRVJxROXVZ1hcv12oxLP7GmU69PzX1/d5wDTJ2gB/RC0VQNJohL91
 KvT8Kffb1NObvozHJZ3Iwsgu/fAH1MJIzm8dP5IFnQzDS+FHKlF3/i0F27mn5bqDcO7LnaoYuwv
 rnY7dTCGqbkn8+ZdnMW9HojJabhKC43Un6WA40SxclCVRn5yD7KYl5XUQDVCeMGdnvpmmTe9eav
 8EDtINaZurjTOEGKU2YUon/SCcOxlvbo3z8lYfBKtXLoOziabP+jwSBdHs+nDtw64qqvZMJgKCD
 uJblxHUrE/sw8xp73lX6X719vShIF8Dn5ldeosLT6TxPuBtgOOO2Bns7U7ilpFbpnUMDZLWV3FM
 lF7/Ke2s0aUJmJQ==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Thu, 17 Dec 2026 23:32:19 +0100, Miguel Ojeda wrote:
> kbuild: add Bash completion for more Rust targets and `CLIPPY`

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] kbuild: add Bash completion for more Rust targets and `CLIPPY`
      https://git.kernel.org/kbuild/c/0efe9519

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped,
reverted or modified (e.g. trailers).

Patches applied to the kbuild-next-unstable branch are accepted pending
wider testing in linux-next and any post-commit review; they will
generally be moved to the kbuild-next branch in about a week if no
issues are found.

Best regards,
-- 
Nicolas


