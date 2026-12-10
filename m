Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913766;
	b=CGiu+lb0k3jR8Fyk85R5FLPgrKL7XXipa5GljLD+6kL3ME1fVmLJdTrKurhVT8/ngNsI
	 IlEaAP5wbqse2QVItAgWd1l1rk28Y7Tj28s1G2yl01MeoYaQ99KZchJt7lEUHQxewLnJY
	 tuNI/FKv0SJxD3eMs9ymOkRkCAEMI4XV5duiHxT91AkY0Odn0Ph+g3TGg3o09lj/GO02e
	 H0Ejh3WuQ4/TsFIqK7iXhgQ1rj6s2vyxD7EMk1Tcp8OxmQaDz1J+n8Xvav6wL/ndy/uTg
	 NXMocFefx+5az+0gTcPwSRrXft6y0z6uHsqmcUfeSqwbIq0ShUZL1pDWDSnh5TyR69g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913766;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cL/gLzrwhnyqK6v+IIalRz/FPi/995rOom8XSxwXfAk=;
	b=kCE6h9BSMui66A1orndXyeJ/WyrHdZ8svTKq3anix72P99IoSiuMZ9s9nyxhrMeMAl47
	 PsbCMAT32TqfiJzTs2DaF9/DH+SXnWzTH0jmatoNRVSaFC2t214mJzBfS9ZSFcktD/kO0
	 T3kLcJK3hjdkomQDzFCW4CqZ/HGWr3/qV8e8UYy46lZ1l7za+snLEGd33ERsRE3u4/Goo
	 HZNHXZta2lTHqApYhvU31n55wk6kJG7RMX6nDB7DCDMkHxDcrpIH0twS//Z8M/DCEIpww
	 +4I4JNk3RZkI8CoJfVUzsZ3ZZ6YyXHbvAeu8/yARTnqQ7QtJPTtZq0U/ygEapcFWNtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nRjaMvzt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.2
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011002.outbound.protection.outlook.com [40.107.208.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49AA606A31A;
	Thu, 10 Dec 2026 14:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nRjaMvzt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W28pX6pv2JoPyHMf6DqqB+3fLOlK4Oprs7Fsrf3DsnOBCmDQg6eiIxtoPuXSjLbEZYvHzpZW6/4MvTqOEVY1YnXcw1UnQ6pFZpIL73SSD//WbbDjffoASmeYDUkBNk/K0ejmTa6FOEYBKCUyw7GJH/iENEyDZi23PKrotkFatyFXlBHSz2HKkBQfnvqflI/c+aUG/+T55FzLrza5xzV3nGPLw03dHrDxy1hMeR21/Crgak1KqxW1Nfi/ydmXifOxdzuyb5nX0cxFxAvHY6P74YIYxZVaeZri7CkqZ4VDR5qmVD8mLyaHyD6gk96x4cmEvrt+f+T5C7+e5j5m5zfB1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cL/gLzrwhnyqK6v+IIalRz/FPi/995rOom8XSxwXfAk=;
 b=LTJ3DoNjsg893TRJLVNShYEaJAH4JNoo9tUgGBS7gOTR0KeY63jl4Qf29d7/+uWL/fdeXhyQbc+el00ihF2osbLotUUv/7F2iu3OC5bcoDUqjq9l1hAdm2YDF56iC8rIjCGyI2saasRZ/iUgHq7Jyxg6YY3nK+oIysB/ySZkxnNxjqcnV3pcldlusSCWA79vF3ejrf3dvYi/Wbh8JlEGfA80DE1UVxdHq7wJkXFDpDq8BNGj8M+PBaYNsrtKXu+MWTi0V9atn/bpmtRYpHziOmoC406fQeCmjZbV0Me5nzRtVwgWLGHNZ8jQQcP8Sm6qitPsNwsKHeh4a+seH8yMzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cL/gLzrwhnyqK6v+IIalRz/FPi/995rOom8XSxwXfAk=;
 b=nRjaMvztPYh6mCjTi4k/N/NmOyJc/LzcbrF1vkAPYK+a0bNALl9+56h1EKHACmi9E7J0X/F7PvZj3FOGa6Dg0I/cgAEOC8MSKDWv/ac4v6jpXGzLWdh9WpG5bR/fWy68I4zHBBm3R0YTyjx1i7elZcqWejSbyHgF3eUhU2OJ6c4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 PH7PR12MB7212.namprd12.prod.outlook.com (2603:10b6:510:207::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 14:42:43 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:42:43 +0000
Message-ID: <85f06c90-2d47-4f66-a4c2-7b9d2630fb9d@amd.com>
Date: Thu, 10 Dec 2026 08:42:41 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
Content-Language: en-US
To: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-integrity@vger.kernel.org,
 Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-acpi@vger.kernel.org
References: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
 <2ee33c62-5767-4a21-9c83-fd64a671ce00@amd.com> <axcvg2JTSQShx2pZ@kernel.org>
 <1fb78539-2710-41fd-9252-a301f764b488@amd.com> <axczYAmJr6l-l50U@kernel.org>
 <CAPuGFs06O_3-6QFBh1saD__1zHLPvaK5KFoaoViR9aRo8gKJoA@mail.gmail.com>
 <7f177b4d-c06e-47fc-a074-0f1529694e38@amd.com>
 <CAPuGFs1uLUr-jX=8oWzo1Dxk-DRL8bGWuNDytQERx_-_tqELfQ@mail.gmail.com>
 <CAPuGFs08XHBtj3oWvyK_4awv6UDrhjenW+ALdcQinnGgQXp_qQ@mail.gmail.com>
 <CAPuGFs0KLjfxvF3QXO49efg4eA30=SAinPhJ-PqBE3Vscm8M7w@mail.gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <CAPuGFs0KLjfxvF3QXO49efg4eA30=SAinPhJ-PqBE3Vscm8M7w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR15CA0026.namprd15.prod.outlook.com
 (2603:10b6:610:51::36) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|PH7PR12MB7212:EE_
X-MS-Office365-Filtering-Correlation-Id: 17e7fb8e-7ead-40ee-bdfb-08df56cbd8e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|56012099006|261102123227099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261009223027099003|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info:
	IfzJqJU36UUVmcHvGl/eQRDKL2qdeFEDZdkR+NGki+vESHstmUSW0uPBmESJbXRfGLmF3blm/gTBzjkYUmTCpALrdz2kN4OPMk4HzB77gXk6MgITY1D+furhlhhaVJop65/4cRFHQ1z6iAHwiMlu5HpTUbF2nEwN499fMNTlppgILdL0SEX6i+ZC2h/XLZvkgXojtG5zWu+gnDKTicwUi9WilO0U6x8XiQ+X10iv6apHksPQFz+pLeSoddhHLYHu3TAr1IquDXYSLQnbeoRxn1wZ/9AOJVv1pyU72J1z0gjIT61eG3ahqpedzdg+GW3pyi2nrdXiVtSdGwzXwFkgw1S7nGUYVYUomI2mI4lW+TtK6GSWzWLM+svSG/XCI0/eR0m3Hx8PoLloXOog9/Jt+gNSbGtKVbTy4qLs0gRCl6hIIIkIcNSO54UFOX+yr47C7A7NhEYEfnghgUvRpmpr/TAxelbW6c43m3VaGWuF036u+kR0QplNIsjEJlFWcoYKSfsvaUzlu6AtezraSUm/60Zxn3Hz3/oP7H9DYpXFL0sKIYdOgyW1cXr0lNLuRoLMbrjLlUIRg+s9KyyWLZl2mTcVVzGGKxZqkuJkps9+6jCUX1YCshIX3vo7SbiFVLnd
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(56012099006)(261102123227099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261009223027099003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZWFpS01HeHNTSy9sRENNSXVZOXk2OTRQR3U2Y0FzZEloL25YemlKZk1yaitR?=
 =?utf-8?B?aWhjNkdEMVdQckJwaUMrN3RTNVRDR3ovc3h2THNKNzJGYm9mNkFDd3NQbnJX?=
 =?utf-8?B?WFI5bnhZVVNXS2ZkKzBINnFmTmdQSS9aTzNEdXBZd0hRV284MDdlTFJZMkJP?=
 =?utf-8?B?aUZKL0cxem9LaGdXVC9pWFBTN09WRnFXdnQxSVFvbnRWbUlHd2M4NTRpZFV5?=
 =?utf-8?B?Wk1rYTk4K2JTSHlueXRuY3lXbXBjY0s4V0lsb2lMVzMxTUlFdVJjTExCK0g2?=
 =?utf-8?B?RlMvanRFR0FqWktRcVJrcmxVeDY3SmxLbHBqbVJXaDA1c0tmRzgxK1VTVjBj?=
 =?utf-8?B?NmN4WEZnM1lUay8vNW5kNm9YaW1xM3hHOVZmV2lleGZNbDVlZHVackxYdmNV?=
 =?utf-8?B?eDJOdmczOUR2NXBiSjFUcUREdnFtSTNxaXlUTEdsdG5mWGZyRWN0eURmYnBt?=
 =?utf-8?B?MGNXTHdqam5KejRqeVJLVW1zbjYvckZLWTE2WGVYSitTaS82NE9mbGd3UjhQ?=
 =?utf-8?B?a21GSWhydm9YK0wzeDltZXJVQ0Y0Q09xeTk0Z0ExeTQ2S044SFRmdWEvWGd2?=
 =?utf-8?B?V0dsY2gzamI5WENWVkVwM3VITVNkS2tyT0JwUURGVmlaSzBsQ1NOajhWMnhw?=
 =?utf-8?B?R0hrb1Jsa2JDZEk0eFNpNGpFUlYxMGgzSFRvYW5icTdSdndGVExDVWxOaXJL?=
 =?utf-8?B?UG4vUnZpM1NpN3BhUzk5U2tHaXlvWnMwQnA5KzZlWUwvS1F6T1BVM3JTRUIw?=
 =?utf-8?B?OGdXdjluNktmd2N3VEswN0pxYURLNnNrRkhpQ1k3emVwUUczNngwQzFnZlNS?=
 =?utf-8?B?cmNhV2hSRDR1aUxTbTNmSXZFbmNqK1plYW11ZzRTajliOVo1SzhpNTRNVGN3?=
 =?utf-8?B?ZTM2MVR4VHBEeVNwL1hYb0V6VFBMQVIvaHAxc3JQN2pyTmVRc3c5aEl5Vkxm?=
 =?utf-8?B?ZWc5d0E4R2JhMThBL2Q5bU0zb01xLzhQL09GWE5VNXpYTW1leEliM0szY2Nr?=
 =?utf-8?B?UHpReklkMStvcmlPSWlHTHFIOFZQQlpuUlIyNUlRNWcwMXJISVp5bDBJL3hE?=
 =?utf-8?B?MGxTalhFb0loREdtTE5BdUNKYkdvdXo3MTNaUFRNUDNJWWFuTlYzWTNOd0Uz?=
 =?utf-8?B?RHduaWp5SUJTQUVVYUJzVjVxMFphbXRhTDJxNE1IN1BRZnI4VTVqelAvb0NY?=
 =?utf-8?B?Wkg0UzZIOWd3WmQ4K3B2bG0yamw0RWFEaHRFWnVFdCt5K3RjQkJONjB4QlJE?=
 =?utf-8?B?UytIWStNbXd3RHRLckFvWS82Z0t2cE9hTHYvYk1XR0NHZHNhTndKWWN0K0hm?=
 =?utf-8?B?R3FLdlBBZS9iM2lIRTRzRmdjN0dsQldvaGpmOGNaN1ZBNmYzV0M0dHlqRjhm?=
 =?utf-8?B?aGVpZ0NEYnhzUjBaOGlTL09lanJvelM0QzNGRGNPMkxvN1ZDYmtOWEdHSVFO?=
 =?utf-8?B?Y1o5bkFKNnI4ZklvNHZyUFBKTkhnbFdoUFRYMVlXMSszTDNiUGFTVE1hUVFG?=
 =?utf-8?B?MVNtSWZtd3IwSGoyMzc1YkRNZ05waDUrR3RNQXhJSktmQXRWNmJpaktOdlpY?=
 =?utf-8?B?TzdNL3VoN1g3WFBPZS9STmQzaEJnblVVY0ZWUUVlZzZ0cm1kMzhhSFNlY1Jw?=
 =?utf-8?B?eVZFZVY4TjFJTmtobEFGSVhNSlV4b0R2ejgzUVUwc2REb0J4a1NYNW9UV3V0?=
 =?utf-8?B?SE8zUEJXcG5YK3d0V3B6a2twWGM0a3RVVjlxdFRkSG5hZ0FWTGlUTjFtZ3Z5?=
 =?utf-8?B?NUllZTRaSTNadHkvYW5ZZ2hYWmJRazNNeFZ0NERTRGxmT0ZVeDdiWlJxZVhL?=
 =?utf-8?B?M3EzeVhsbU9NL241WEpObE9DcUs5cnhqUTBseGhZQ2U2QkNMY3pObGJ2U09m?=
 =?utf-8?B?bTJ6bVNjZzRVMURLNVNQdTdzdTg2cmVlRHFPSWlpY0lPRnBkdWhDSGlKVElN?=
 =?utf-8?B?RU1sb251NjN1VHp0Tk9qV2NIZ2RzbU1ESVFMR2lOOFFvajVXZU9VUTdmSkZ0?=
 =?utf-8?B?UnpHMWE2SlYwV0hHbk9rV3U3aXhzQTRiMGcrRVArZ0lSYkVHdGRGblY0bGw5?=
 =?utf-8?B?QkxmMm52amF1WkRzT2FZU0g1UlluMGxXeGtrdExPQ1JIMExpZUcrMmRLUjVm?=
 =?utf-8?B?VkptRUlYWjcxSFRpVmsybUF0RTBrMWc4cWttZXd0UUxWdzRqbk1JaURHNlMx?=
 =?utf-8?B?cTZFYy9xcUxGZ0tDYVJKbkFlZCtyb0w1WjFnc05abjhPZUxDNnRJZkJNTlh0?=
 =?utf-8?B?RUtFT3B0bjVpZlhxbUFnbGUvNlVVVDJodjNLU204cjlRdFlIVUVvVkZrU2lD?=
 =?utf-8?Q?b9I6lmHekkQn9musPJ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17e7fb8e-7ead-40ee-bdfb-08df56cbd8e8
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:42:43.0123
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6PEqtTOFr3tAAu+N/wn1TsF48s7i9RmzKrjO40DdgRCQSRFdOwz9HGNtzi7/ZKIzJWmEx6LQWWVRCObPtMHBwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7212



On 12/10/26 07:42, Nasrollah Hilmi wrote:
> Hi Mario,
> 
> I am writing to provide a quick update regarding the TPM 500ms delay
> issue on my HP OMEN 15-en1xxx.
> 
> I have noticed that on recent kernel versions, this issue no longer
> occurs, even without applying the DMI-quirk patch; it appears the
> kernel now handles this by default. 

Sounds like the best outcome.

> Could you please let me know if
> the previous report was merged and if these fixes are now officially
> available to all users in recent kernel releases?
As mentioned previously we weren't going to merge this until later 7.5 
RC's or 7.6.

So no, nothing has been merged and I'll discard my plan to submit it 
next cycle.

If you would like to figure out why this is fixed I suggest you do a 
bisect between your known bad and good points.

https://www.kernel.org/doc/html/latest/admin-guide/bug-bisect.html

The "typical" bisect is for finding a regression and so good comes 
before bad in history.  To avoid confusing yourself (and git bisect)
you should use '--term-old=broken --term-new=fixed'.

Then run your bisect for each step (starting with git bisect broken 
$OLD; gib bisect fixed $NEW).

If you don't care to identify the fix that's fine too.  But we have no 
idea why it's working now without you doing the bisect.
